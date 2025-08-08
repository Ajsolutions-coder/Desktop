unit UManAtualizaCSOSNNFeRecebida;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  UClassGlobal, FireDAC.Comp.Client;

type
  TfrmManAtualizaCSOSNNFeRecebida = class(TFrmManPadrao)
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
  private
    { Private declarations }
    procedure FiltrarDados();
  public
    { Public declarations }
  end;

var
  frmManAtualizaCSOSNNFeRecebida: TfrmManAtualizaCSOSNNFeRecebida;

implementation

uses
  UDMBase, UDMNotaFiscalEmitida;

{$R *.dfm}

{ TfrmManAtualizaCSOSNNFeRecebida }

procedure TfrmManAtualizaCSOSNNFeRecebida.FiltrarDados;
var
  Query, QueryEdit: TFDQuery;
  vHintNFe: THintWindow;
begin
  //Busco o código do produto
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                          ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_produto,                                            ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_cfop,                                               ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_ncm,                                                ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_cest,                                               ');
    Query.SQL.Add('     case when tb_nota_fiscal_item.nfi_cfop = ''1102'' then ''102''              ');
    Query.SQL.Add('          when tb_nota_fiscal_item.nfi_cfop = ''1403'' then ''500''              ');
    Query.SQL.Add('          when tb_nota_fiscal_item.nfi_cfop = ''2102'' then ''102''              ');
    Query.SQL.Add('          when tb_nota_fiscal_item.nfi_cfop = ''2403'' then ''500''              ');
    Query.SQL.Add('     end as csosn                                                                ');
    Query.SQL.Add(' from tb_nota_fiscal_item                                                        ');
    Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id) ');
    Query.SQL.Add(' where                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal_item.nfi_empresa = :nfi_empresa)                            ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal.nf_dt_emissao between :data1 and :data2)                    ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal.nf_entrada_saida = ''E'')                                   ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''2949'')                                  ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''2910'')                                  ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''1949'')                                  ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''1353'')                                  ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''2353'')                                  ');
    Query.SQL.Add('   and                                                                           ');
    Query.SQL.Add('     (tb_nota_fiscal_item.nfi_cfop <> ''1556'')                                  ');
    Query.SQL.Add(' group by tb_nota_fiscal_item.nfi_produto,                                       ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_cfop,                                               ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_ncm,                                                ');
    Query.SQL.Add('     tb_nota_fiscal_item.nfi_cest                                                ');

    Query.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data1').AsDate := edtDataInicial.Date;
    Query.ParamByName('data2').AsDate := edtDataFinal.Date;

    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin

      end;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

end.
