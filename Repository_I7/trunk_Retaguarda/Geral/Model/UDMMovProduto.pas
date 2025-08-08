unit UDMMovProduto;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDMMovProduto = class(TDataModule)
    fdtrnsMovProduto: TFDTransaction;
    fdqryLISTA_MOV_PRODUTO: TFDQuery;
    fdqryTB_MOV_PRODUTO: TFDQuery;
    dsLISTA_MOV_PRODUTO: TDataSource;
    dsTB_MOV_PRODUTO: TDataSource;
    fdqryLISTA_MOV_PRODUTO_ITEM: TFDQuery;
    fdqryTB_MOV_PRODUTO_ITEM: TFDQuery;
    dsLISTA_MOV_PRODUTO_ITEM: TDataSource;
    dsTB_MOV_PRODUTO_ITEM: TDataSource;
    fdqryLISTA_MOV_PRODUTOMVP_EMPRESA: TIntegerField;
    fdqryLISTA_MOV_PRODUTOMVP_ID: TIntegerField;
    fdqryLISTA_MOV_PRODUTOMVP_DT_EMISSAO: TDateField;
    fdqryLISTA_MOV_PRODUTOMVP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOV_PRODUTOMVP_USUARIO: TIntegerField;
    fdqryLISTA_MOV_PRODUTOMVP_VALOR_ENTRADA: TBCDField;
    fdqryLISTA_MOV_PRODUTOMVP_VALOR_SAIDA: TBCDField;
    fdqryLISTA_MOV_PRODUTOMVP_VALOR_DIFERENCA: TBCDField;
    fdqryLISTA_MOV_PRODUTOMVP_OBSERVACAO: TStringField;
    fdqryTB_MOV_PRODUTOMVP_EMPRESA: TIntegerField;
    fdqryTB_MOV_PRODUTOMVP_ID: TIntegerField;
    fdqryTB_MOV_PRODUTOMVP_DT_EMISSAO: TDateField;
    fdqryTB_MOV_PRODUTOMVP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_MOV_PRODUTOMVP_USUARIO: TIntegerField;
    fdqryTB_MOV_PRODUTOMVP_VALOR_ENTRADA: TBCDField;
    fdqryTB_MOV_PRODUTOMVP_VALOR_SAIDA: TBCDField;
    fdqryTB_MOV_PRODUTOMVP_VALOR_DIFERENCA: TBCDField;
    fdqryTB_MOV_PRODUTOMVP_OBSERVACAO: TStringField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_EMPRESA: TIntegerField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO: TIntegerField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_SEQUENCIA: TIntegerField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_PRODUTO: TIntegerField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_QUANTIDADE: TBCDField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_UNIDADE: TStringField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV: TStringField;
    fdqryLISTA_MOV_PRODUTO_ITEMPRD_DESCRICAO: TStringField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_EMPRESA: TIntegerField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO: TIntegerField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_SEQUENCIA: TIntegerField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_PRODUTO: TIntegerField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_QUANTIDADE: TBCDField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO: TBCDField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL: TBCDField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_UNIDADE: TStringField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_TIPO_MOV: TStringField;
    fdqryLISTA_MOV_PRODUTOMVP_STATUS: TStringField;
    fdqryTB_MOV_PRODUTOMVP_STATUS: TStringField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_OBSERVACAO: TStringField;
    fdqryTB_MOV_PRODUTOFC_TOTAL_ENTRADAS: TCurrencyField;
    fdqryTB_MOV_PRODUTOFC_TOTAL_SAIDAS: TCurrencyField;
    fdqryTB_MOV_PRODUTOMVP_DESTINATARIO: TStringField;
    fdqryTB_MOV_PRODUTOMVP_DEST_ID: TIntegerField;
    fdqryTB_MOV_PRODUTOMVP_DEST_NOME: TStringField;
    fdqryTB_MOV_PRODUTOMVP_TIPO: TIntegerField;
    fdqryLISTA_MOV_PRODUTOMVP_TIPO: TIntegerField;
    fdqryLISTA_MOV_PRODUTOMVP_DESTINATARIO: TStringField;
    fdqryLISTA_MOV_PRODUTOMVP_DEST_ID: TIntegerField;
    fdqryLISTA_MOV_PRODUTOMVP_DEST_NOME: TStringField;
    fdqryREL_MOV_PRODUTO: TFDQuery;
    fdqryREL_MOV_PRODUTO_ITEM: TFDQuery;
    frxREL_MOV_PRODUTO: TfrxDBDataset;
    frxREL_MOV_PRODUTO_ITEM: TfrxDBDataset;
    frxIMPRIME_MOVIMENTACAO: TfrxReport;
    fdqryLISTA_MOV_PRODUTOMVPT_DESCRICAO: TStringField;
    fdqryREL_MOV_PRODUTOMVP_EMPRESA: TIntegerField;
    fdqryREL_MOV_PRODUTOMVP_ID: TIntegerField;
    fdqryREL_MOV_PRODUTOMVP_DT_EMISSAO: TDateField;
    fdqryREL_MOV_PRODUTOMVP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryREL_MOV_PRODUTOMVP_USUARIO: TIntegerField;
    fdqryREL_MOV_PRODUTOMVP_TIPO: TIntegerField;
    fdqryREL_MOV_PRODUTOMVP_VALOR_ENTRADA: TBCDField;
    fdqryREL_MOV_PRODUTOMVP_VALOR_SAIDA: TBCDField;
    fdqryREL_MOV_PRODUTOMVP_VALOR_DIFERENCA: TBCDField;
    fdqryREL_MOV_PRODUTOMVP_OBSERVACAO: TStringField;
    fdqryREL_MOV_PRODUTOMVP_STATUS: TStringField;
    fdqryREL_MOV_PRODUTOMVP_DESTINATARIO: TStringField;
    fdqryREL_MOV_PRODUTOMVP_DEST_ID: TIntegerField;
    fdqryREL_MOV_PRODUTOMVP_DEST_NOME: TStringField;
    fdqryREL_MOV_PRODUTOMVPT_DESCRICAO: TStringField;
    fdqryLISTA_MOV_PRODUTO_ITEMMVPI_DT_EMISSAO: TDateField;
    fdqryTB_MOV_PRODUTO_ITEMMVPI_DT_EMISSAO: TDateField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_EMPRESA: TIntegerField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_MOV_PRODUTO: TIntegerField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_SEQUENCIA: TIntegerField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_PRODUTO: TIntegerField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_QUANTIDADE: TBCDField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_VALOR_UNITARIO: TBCDField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL: TBCDField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_UNIDADE: TStringField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_DT_EMISSAO: TDateField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_TIPO_MOV: TStringField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_OBSERVACAO: TStringField;
    fdqryREL_MOV_PRODUTO_ITEMPRD_DESCRICAO: TStringField;
    fdqryREL_MOV_PRODUTOMVP_FILTRO: TStringField;
    fdqryREL_MOV_PRODUTO_ITEMMVPI_FILTRO: TStringField;
    frxREL_MOVIMENTACAO: TfrxReport;
    fdqryREL_MOVIMENTACAO: TFDQuery;
    frxdbREL_MOVIMENTACAO: TfrxDBDataset;
    fdqryREL_MOVIMENTACAOMVP_ID: TIntegerField;
    fdqryREL_MOVIMENTACAOMVP_TIPO: TIntegerField;
    fdqryREL_MOVIMENTACAOMVP_DEST_ID: TIntegerField;
    fdqryREL_MOVIMENTACAOMVP_DEST_NOME: TStringField;
    fdqryREL_MOVIMENTACAOMVP_STATUS: TStringField;
    fdqryREL_MOVIMENTACAOMVP_TIPO_DESTINATARIO: TStringField;
    fdqryREL_MOVIMENTACAOMVPI_TIPO_MOV: TStringField;
    fdqryREL_MOVIMENTACAOMVPT_DESCRICAO: TStringField;
    fdqryREL_MOVIMENTACAOMVPI_MOV_PRODUTO: TIntegerField;
    fdqryREL_MOVIMENTACAOMVPI_PRODUTO: TIntegerField;
    fdqryREL_MOVIMENTACAOMVPI_UNIDADE: TStringField;
    fdqryREL_MOVIMENTACAOPRD_DESCRICAO: TStringField;
    fdqryREL_MOVIMENTACAOMVPI_QUEBRA: TStringField;
    fdqryREL_MOVIMENTACAOMVPI_TIT_QUEBRA: TStringField;
    fdqryREL_MOVIMENTACAOMVPI_QUANTIDADE: TBCDField;
    fdqryREL_MOVIMENTACAOMVPI_VALOR_TOTAL: TBCDField;
    fdqryREL_MOVIMENTACAOMVP_DT_EMISSAO: TDateField;
    procedure fdqryTB_MOV_PRODUTOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMMovProduto: TDMMovProduto;

implementation

uses UDMBase;

{$R *.dfm}

procedure TDMMovProduto.fdqryTB_MOV_PRODUTOCalcFields(DataSet: TDataSet);
var
  Registro: TBookmark;
begin
  fdqryTB_MOV_PRODUTOFC_TOTAL_ENTRADAS.AsCurrency := 0;
  fdqryTB_MOV_PRODUTOFC_TOTAL_SAIDAS.AsCurrency   := 0;

  Registro := fdqryLISTA_MOV_PRODUTO_ITEM.GetBookmark;
  fdqryLISTA_MOV_PRODUTO_ITEM.DisableControls;
  try
    fdqryLISTA_MOV_PRODUTO_ITEM.First;
    while not(fdqryLISTA_MOV_PRODUTO_ITEM.Eof) do
    begin
      if (fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString = 'E') then
        fdqryTB_MOV_PRODUTOFC_TOTAL_ENTRADAS.AsCurrency := fdqryTB_MOV_PRODUTOFC_TOTAL_ENTRADAS.AsCurrency + fdqryLISTA_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL.AsCurrency
      else
      if (fdqryLISTA_MOV_PRODUTO_ITEMMVPI_TIPO_MOV.AsString = 'S') then
        fdqryTB_MOV_PRODUTOFC_TOTAL_SAIDAS.AsCurrency := fdqryTB_MOV_PRODUTOFC_TOTAL_SAIDAS.AsCurrency + fdqryLISTA_MOV_PRODUTO_ITEMMVPI_VALOR_TOTAL.AsCurrency;
      fdqryLISTA_MOV_PRODUTO_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_MOV_PRODUTO_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_MOV_PRODUTO_ITEM.GotoBookmark(Registro);
      fdqryLISTA_MOV_PRODUTO_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_MOV_PRODUTO_ITEM.EnableControls;
  end;
end;

end.
