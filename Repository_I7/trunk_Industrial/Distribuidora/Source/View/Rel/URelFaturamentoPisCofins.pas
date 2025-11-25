unit URelFaturamentoPisCofins;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, frxClass, frxDBSet, System.StrUtils;

type
  TfrmRelFaturamentoPisCofins = class(TFrmRelPadrao)
    pnl3: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grp1: TGroupBox;
    chkEntrada: TCheckBox;
    chkSaida: TCheckBox;
    chkCupom: TCheckBox;
    fdmFaturamento: TFDMemTable;
    fdqryFaturamentoFAT_TIPO: TStringField;
    fdqryFaturamentoFAT_CST: TStringField;
    fdqryFaturamentoFAT_CFOP: TStringField;
    fdqryFaturamentoFAT_VLR_TOTAL: TCurrencyField;
    fdqryFaturamentoFAT_BASE_ICMS: TCurrencyField;
    fdqryFaturamentoFAT_VLR_ICMS: TCurrencyField;
    fdqryFaturamentoFAT_BASE_ST: TCurrencyField;
    fdqryFaturamentoFAT_VLR_ST: TCurrencyField;
    fdqryFaturamentoFAT_VLR_PIS: TCurrencyField;
    fdqryFaturamentoFAT_VLR_COFINS: TCurrencyField;
    frxdbdtstFaturamento: TfrxDBDataset;
    frxFaturamento: TfrxReport;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure FiltrarDados;

  public
    { Public declarations }
  end;

var
  frmRelFaturamentoPisCofins: TfrmRelFaturamentoPisCofins;
  vEntrada, vSaida, vCupom, vDesFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UDMBase, UDMProduto;

procedure TfrmRelFaturamentoPisCofins.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada. - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial. - VERIFIQUE!!!');
      end;

      //Filtrando os dados
      FiltrarDados;

      if (fdmFaturamento.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      fdmFaturamento.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFaturamentoPisCofins.FiltrarDados;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;

    fdmFaturamento.Close;
    fdmFaturamento.Open;
    fdmFaturamento.EmptyDataSet;

    if (vEntrada = 'S') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                                                                                          ');
      Query.SQL.Add('    case tb_produto_tributo.prdt_pis_cst_ent when ''01'' then ''01 - Operacao Tributavel com Aliquota Basica''                           ');
      Query.SQL.Add('                                             when ''02'' then ''02 - Operacao Tributavel com Aliquota Diferenciada''                     ');
      Query.SQL.Add('                                             when ''03'' then ''03 - Operacao Tributavel com Aliquota por Unidade de Medida de Produto'' ');
      Query.SQL.Add('                                             when ''04'' then ''04 - Operacao Tributavel Monofasica - Revenda a Aliquota Zero''          ');
      Query.SQL.Add('                                             when ''05'' then ''05 - Operacao Tributavel por Substituicao Tributaria''                   ');
      Query.SQL.Add('                                             when ''06'' then ''06 - Operacao Tributavel a Aliquota Zero''                               ');
      Query.SQL.Add('                                             when ''07'' then ''07 - Operacao Isenta da Contribuicao''                                   ');
      Query.SQL.Add('                                             when ''08'' then ''08 - Operacao sem Incidencia da Contribuicao''                           ');
      Query.SQL.Add('                                             when ''09'' then ''09 - Operacao com Suspensao da Contribuicao''                            ');
      Query.SQL.Add('                                             when ''49'' then ''49 - Outras Operacoes de Saida''                                         ');
      Query.SQL.Add('                                             when ''50'' then ''50 - Operacao com Direito a Credito - Vinculada Exclusivamente a Receita Tributada no Mercado Interno''                               ');
      Query.SQL.Add('                                             when ''51'' then ''51 - Operacao com Direito a Credito – Vinculada Exclusivamente a Receita Nao Tributada no Mercado Interno''                           ');
      Query.SQL.Add('                                             when ''52'' then ''52 - Operacao com Direito a Credito - Vinculada Exclusivamente a Receita de Exportacao''                                              ');
      Query.SQL.Add('                                             when ''53'' then ''53 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno''                           ');
      Query.SQL.Add('                                             when ''54'' then ''54 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas no Mercado Interno e de Exportacao''                            ');
      Query.SQL.Add('                                             when ''55'' then ''55 - Operacao com Direito a Credito - Vinculada a Receitas Nao-Tributadas no Mercado Interno e de Exportacao''                        ');
      Query.SQL.Add('                                             when ''56'' then ''56 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno, e de Exportacao''          ');
      Query.SQL.Add('                                             when ''60'' then ''60 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita Tributada no Mercado Interno''                      ');
      Query.SQL.Add('                                             when ''61'' then ''61 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita Nao-Tributada no Mercado Interno''                  ');
      Query.SQL.Add('                                             when ''62'' then ''62 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita de Exportacao''                                     ');
      Query.SQL.Add('                                             when ''63'' then ''53 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno''                  ');
      Query.SQL.Add('                                             when ''64'' then ''64 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas no Mercado Interno e de Exportacao''                   ');
      Query.SQL.Add('                                             when ''65'' then ''65 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Nao-Tributadas no Mercado Interno e de Exportacao''               ');
      Query.SQL.Add('                                             when ''66'' then ''66 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno, e de Exportacao'' ');
      Query.SQL.Add('                                             when ''67'' then ''67 - Credito Presumido - Outras Operacoes''                                                                                           ');
      Query.SQL.Add('                                             when ''70'' then ''70 - Operacao de Aquisicao sem Direito a Credito''                                                                                    ');
      Query.SQL.Add('                                             when ''71'' then ''71 - Operacao de Aquisicao com Isencao''                                                                                              ');
      Query.SQL.Add('                                             when ''72'' then ''72 - Operacao de Aquisicao com Suspensao''                                                                                            ');
      Query.SQL.Add('                                             when ''73'' then ''73 - Operacao de Aquisicao a Aliquota Zero''                                                                                          ');
      Query.SQL.Add('                                             when ''74'' then ''74 - Operacao de Aquisicao sem Incidencia da Contribuicao''                                                                           ');
      Query.SQL.Add('                                             when ''75'' then ''75 - Operacao de Aquisicao por Substituicao Tributaria''                                                                              ');
      Query.SQL.Add('                                             when ''98'' then ''98 - Outras Operacoes de Entrada''                                                                                                    ');
      Query.SQL.Add('                                             when ''99'' then ''99 - Outras Operacoes''                                                                                                               ');
      Query.SQL.Add('    end as prdt_pis_cst_ent,                                                                                                                                                                    ');
      Query.SQL.Add('    tb_nota_fiscal_item.nfi_cfop,                                                                                               ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)) as nfi_valor_total,                                                   ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_bc, 0)) as nfi_icms_bc,                                                           ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_valor, 0)) as nfi_icms_valor,                                                     ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_st_bc, 0)) as nfi_icms_st_bc,                                                     ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_st_valor, 0)) as nfi_icms_st_valor,                                               ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_pis_valor, 0)) as nfi_pis_entrada,                                                       ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_confins_valor, 0)) as nfi_cofins_entrada                                                 ');
      Query.SQL.Add(' from tb_produto                                                                                                                                                                                           ');
      Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)                                             ');
      Query.SQL.Add('    left outer join tb_nota_fiscal_item on (tb_produto.prd_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_produto.prd_id = tb_nota_fiscal_item.nfi_produto)                                            ');
      Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                                       ');
      Query.SQL.Add('    left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)                         ');
      Query.SQL.Add(' where                                                                                                                                                                                                     ');
      Query.SQL.Add('    (                                                                                                                                                                                                      ');
      Query.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa)                                 ');
      Query.SQL.Add('     and                                                                       ');
      Query.SQL.Add('       (tb_natureza_operacao.nop_emitir_receber = ''R'')                       ');
      Query.SQL.Add('     and                                                                       ');
      Query.SQL.Add('       (tb_nota_fiscal.nf_dt_emissao between :DataInicial and :DataFinal)      ');
      Query.SQL.Add('    )                                                                          ');
      Query.SQL.Add(' group by tb_produto_tributo.prdt_pis_cst_ent,                                 ');
      Query.SQL.Add('          tb_nota_fiscal_item.nfi_cfop,                                        ');
      Query.SQL.Add('          tb_produto_tributo.prdt_pis_aliq_ent                                 ');
      Query.SQL.Add(' order by tb_produto_tributo.prdt_pis_cst_ent                                  ');                                                                    ;
      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('datainicial').AsDate    := vDataInicial;
      Query.ParamByName('datafinal').AsDate      := vDataFinal;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not (Query.Eof) do
        begin
          fdmFaturamento.Insert;
            fdqryFaturamentoFAT_TIPO.AsString         := 'ENTRADAS';
            fdqryFaturamentoFAT_CST.AsString          := UpperCase(Query.FieldByName('prdt_pis_cst_ent').AsString);
            fdqryFaturamentoFAT_CFOP.AsString         := Query.FieldByName('nfi_cfop').AsString;
            fdqryFaturamentoFAT_VLR_TOTAL.AsCurrency  := Query.FieldByName('nfi_valor_total').AsCurrency;
            fdqryFaturamentoFAT_BASE_ICMS.AsCurrency  := Query.FieldByName('nfi_icms_bc').AsCurrency;
            fdqryFaturamentoFAT_VLR_ICMS.AsCurrency   := Query.FieldByName('nfi_icms_valor').AsCurrency;
            fdqryFaturamentoFAT_BASE_ST.AsCurrency    := Query.FieldByName('nfi_icms_st_bc').AsCurrency;
            fdqryFaturamentoFAT_VLR_ST.AsCurrency     := Query.FieldByName('nfi_icms_st_valor').AsCurrency;
            fdqryFaturamentoFAT_VLR_PIS.AsCurrency    := Query.FieldByName('nfi_pis_entrada').AsCurrency;
            fdqryFaturamentoFAT_VLR_COFINS.AsCurrency := Query.FieldByName('nfi_cofins_entrada').AsCurrency;
          fdmFaturamento.Post;
          Query.Next;
        end;
      end;
    end;

    if (vSaida = 'S') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                                                                                              ');
      Query.SQL.Add('    case tb_produto_tributo.prdt_pis_cst_sai when ''01'' then ''01 - Operacao Tributavel com Aliquota Basica''                           ');
      Query.SQL.Add('                                             when ''02'' then ''02 - Operacao Tributavel com Aliquota Diferenciada''                     ');
      Query.SQL.Add('                                             when ''03'' then ''03 - Operacao Tributavel com Aliquota por Unidade de Medida de Produto'' ');
      Query.SQL.Add('                                             when ''04'' then ''04 - Operacao Tributavel Monofasica - Revenda a Aliquota Zero''          ');
      Query.SQL.Add('                                             when ''05'' then ''05 - Operacao Tributavel por Substituicao Tributaria''                   ');
      Query.SQL.Add('                                             when ''06'' then ''06 - Operacao Tributavel a Aliquota Zero''                               ');
      Query.SQL.Add('                                             when ''07'' then ''07 - Operacao Isenta da Contribuicao''                                   ');
      Query.SQL.Add('                                             when ''08'' then ''08 - Operacao sem Incidencia da Contribuicao''                           ');
      Query.SQL.Add('                                             when ''09'' then ''09 - Operacao com Suspensao da Contribuicao''                            ');
      Query.SQL.Add('                                             when ''49'' then ''49 - Outras Operacoes de Saida''                                         ');
      Query.SQL.Add('                                             when ''50'' then ''50 - Operacao com Direito a Credito - Vinculada Exclusivamente a Receita Tributada no Mercado Interno''                               ');
      Query.SQL.Add('                                             when ''51'' then ''51 - Operacao com Direito a Credito – Vinculada Exclusivamente a Receita Nao Tributada no Mercado Interno''                           ');
      Query.SQL.Add('                                             when ''52'' then ''52 - Operacao com Direito a Credito - Vinculada Exclusivamente a Receita de Exportacao''                                              ');
      Query.SQL.Add('                                             when ''53'' then ''53 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno''                           ');
      Query.SQL.Add('                                             when ''54'' then ''54 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas no Mercado Interno e de Exportacao''                            ');
      Query.SQL.Add('                                             when ''55'' then ''55 - Operacao com Direito a Credito - Vinculada a Receitas Nao-Tributadas no Mercado Interno e de Exportacao''                        ');
      Query.SQL.Add('                                             when ''56'' then ''56 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno, e de Exportacao''          ');
      Query.SQL.Add('                                             when ''60'' then ''60 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita Tributada no Mercado Interno''                      ');
      Query.SQL.Add('                                             when ''61'' then ''61 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita Nao-Tributada no Mercado Interno''                  ');
      Query.SQL.Add('                                             when ''62'' then ''62 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita de Exportacao''                                     ');
      Query.SQL.Add('                                             when ''63'' then ''53 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno''                  ');
      Query.SQL.Add('                                             when ''64'' then ''64 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas no Mercado Interno e de Exportacao''                   ');
      Query.SQL.Add('                                             when ''65'' then ''65 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Nao-Tributadas no Mercado Interno e de Exportacao''               ');
      Query.SQL.Add('                                             when ''66'' then ''66 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno, e de Exportacao'' ');
      Query.SQL.Add('                                             when ''67'' then ''67 - Credito Presumido - Outras Operacoes''                                                                                           ');
      Query.SQL.Add('                                             when ''70'' then ''70 - Operacao de Aquisicao sem Direito a Credito''                                                                                    ');
      Query.SQL.Add('                                             when ''71'' then ''71 - Operacao de Aquisicao com Isencao''                                                                                              ');
      Query.SQL.Add('                                             when ''72'' then ''72 - Operacao de Aquisicao com Suspensao''                                                                                            ');
      Query.SQL.Add('                                             when ''73'' then ''73 - Operacao de Aquisicao a Aliquota Zero''                                                                                          ');
      Query.SQL.Add('                                             when ''74'' then ''74 - Operacao de Aquisicao sem Incidencia da Contribuicao''                                                                           ');
      Query.SQL.Add('                                             when ''75'' then ''75 - Operacao de Aquisicao por Substituicao Tributaria''                                                                              ');
      Query.SQL.Add('                                             when ''98'' then ''98 - Outras Operacoes de Entrada''                                                                                                    ');
      Query.SQL.Add('                                             when ''99'' then ''99 - Outras Operacoes''                                                                                                               ');
      Query.SQL.Add('    end as prdt_pis_cst_sai,                                                                                                                                                                    ');
      Query.SQL.Add('    tb_nota_fiscal_item.nfi_cfop,                                                                                               ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_valor_total, 0)) as nfi_valor_total,                                                   ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_bc, 0)) as nfi_icms_bc,                                                           ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_valor, 0)) as nfi_icms_valor,                                                     ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_st_bc, 0)) as nfi_icms_st_bc,                                                     ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_icms_st_valor, 0)) as nfi_icms_st_valor,                                               ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_pis_valor, 0)) as nfi_pis_saida,                                                       ');
      Query.SQL.Add('    sum(coalesce(tb_nota_fiscal_item.nfi_confins_valor, 0)) as nfi_cofins_saida                                                 ');
      Query.SQL.Add(' from tb_produto                                                                                                                                                                                           ');
      Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)                                             ');
      Query.SQL.Add('    left outer join tb_nota_fiscal_item on (tb_produto.prd_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_produto.prd_id = tb_nota_fiscal_item.nfi_produto)                                            ');
      Query.SQL.Add('    left outer join tb_nota_fiscal on (tb_nota_fiscal_item.nfi_empresa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_nota_fiscal = tb_nota_fiscal.nf_id)                                       ');
      Query.SQL.Add('    left outer join tb_natureza_operacao on (tb_nota_fiscal.nf_empresa = tb_natureza_operacao.nop_empresa) and (tb_nota_fiscal.nf_natureza_operacao = tb_natureza_operacao.nop_id)                         ');
      Query.SQL.Add(' where                                                                                                                                                                                                     ');
      Query.SQL.Add('    (                                                                                                                                                                                                      ');
      Query.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa)                                     ');
      Query.SQL.Add('     and                                                                           ');
      Query.SQL.Add('       ((tb_nota_fiscal.nf_status = ''T'') or (tb_nota_fiscal.nf_status = ''E''))  ');
      Query.SQL.Add('     and                                                                           ');
      Query.SQL.Add('       (tb_natureza_operacao.nop_emitir_receber = ''E'')                           ');
      Query.SQL.Add('     and                                                                           ');
      Query.SQL.Add('       (tb_nota_fiscal.nf_dt_emissao between :DataInicial and :DataFinal)          ');
      Query.SQL.Add('    )                                                                              ');
      Query.SQL.Add(' group by tb_produto_tributo.prdt_pis_cst_sai,                                     ');
      Query.SQL.Add('          tb_nota_fiscal_item.nfi_cfop,                                            ');
      Query.SQL.Add('          tb_produto_tributo.prdt_pis_aliq_sai                                     ');
      Query.SQL.Add(' order by tb_produto_tributo.prdt_pis_cst_sai                                      ');                                                                    ;

      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('datainicial').AsDate    := vDataInicial;
      Query.ParamByName('datafinal').AsDate      := vDataFinal;

      Query.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sqlpiscofinssai.txt');

      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not (Query.Eof) do
        begin
          fdmFaturamento.Insert;
            fdqryFaturamentoFAT_TIPO.AsString         := 'SAÍDAS';
            fdqryFaturamentoFAT_CST.AsString          := UpperCase(Query.FieldByName('prdt_pis_cst_sai').AsString);
            fdqryFaturamentoFAT_CFOP.AsString         := Query.FieldByName('nfi_cfop').AsString;
            fdqryFaturamentoFAT_VLR_TOTAL.AsCurrency  := Query.FieldByName('nfi_valor_total').AsCurrency;
            fdqryFaturamentoFAT_BASE_ICMS.AsCurrency  := Query.FieldByName('nfi_icms_bc').AsCurrency;
            fdqryFaturamentoFAT_VLR_ICMS.AsCurrency   := Query.FieldByName('nfi_icms_valor').AsCurrency;
            fdqryFaturamentoFAT_BASE_ST.AsCurrency    := Query.FieldByName('nfi_icms_st_bc').AsCurrency;
            fdqryFaturamentoFAT_VLR_ST.AsCurrency     := Query.FieldByName('nfi_icms_st_valor').AsCurrency;
            fdqryFaturamentoFAT_VLR_PIS.AsCurrency    := Query.FieldByName('nfi_pis_saida').AsCurrency;
            fdqryFaturamentoFAT_VLR_COFINS.AsCurrency := Query.FieldByName('nfi_cofins_saida').AsCurrency;
          fdmFaturamento.Post;
          Query.Next;
        end;
      end;
    end;

    if (vCupom = 'S') then
    begin
      Query.Close;
      Query.SQL.Clear;
      Query.SQL.Add('select                                                                                                                          ');
      Query.SQL.Add('    case tb_produto_tributo.prdt_pis_cst_sai when ''01'' then ''01 - Operacao Tributavel com Aliquota Basica''                           ');
      Query.SQL.Add('                                             when ''02'' then ''02 - Operacao Tributavel com Aliquota Diferenciada''                     ');
      Query.SQL.Add('                                             when ''03'' then ''03 - Operacao Tributavel com Aliquota por Unidade de Medida de Produto'' ');
      Query.SQL.Add('                                             when ''04'' then ''04 - Operacao Tributavel Monofasica - Revenda a Aliquota Zero''          ');
      Query.SQL.Add('                                             when ''05'' then ''05 - Operacao Tributavel por Substituicao Tributaria''                   ');
      Query.SQL.Add('                                             when ''06'' then ''06 - Operacao Tributavel a Aliquota Zero''                               ');
      Query.SQL.Add('                                             when ''07'' then ''07 - Operacao Isenta da Contribuicao''                                   ');
      Query.SQL.Add('                                             when ''08'' then ''08 - Operacao sem Incidencia da Contribuicao''                           ');
      Query.SQL.Add('                                             when ''09'' then ''09 - Operacao com Suspensao da Contribuicao''                            ');
      Query.SQL.Add('                                             when ''49'' then ''49 - Outras Operacoes de Saida''                                         ');
      Query.SQL.Add('                                             when ''50'' then ''50 - Operacao com Direito a Credito - Vinculada Exclusivamente a Receita Tributada no Mercado Interno''                               ');
      Query.SQL.Add('                                             when ''51'' then ''51 - Operacao com Direito a Credito – Vinculada Exclusivamente a Receita Nao Tributada no Mercado Interno''                           ');
      Query.SQL.Add('                                             when ''52'' then ''52 - Operacao com Direito a Credito - Vinculada Exclusivamente a Receita de Exportacao''                                              ');
      Query.SQL.Add('                                             when ''53'' then ''53 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno''                           ');
      Query.SQL.Add('                                             when ''54'' then ''54 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas no Mercado Interno e de Exportacao''                            ');
      Query.SQL.Add('                                             when ''55'' then ''55 - Operacao com Direito a Credito - Vinculada a Receitas Nao-Tributadas no Mercado Interno e de Exportacao''                        ');
      Query.SQL.Add('                                             when ''56'' then ''56 - Operacao com Direito a Credito - Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno, e de Exportacao''          ');
      Query.SQL.Add('                                             when ''60'' then ''60 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita Tributada no Mercado Interno''                      ');
      Query.SQL.Add('                                             when ''61'' then ''61 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita Nao-Tributada no Mercado Interno''                  ');
      Query.SQL.Add('                                             when ''62'' then ''62 - Credito Presumido - Operacao de Aquisicao Vinculada Exclusivamente a Receita de Exportacao''                                     ');
      Query.SQL.Add('                                             when ''63'' then ''53 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno''                  ');
      Query.SQL.Add('                                             when ''64'' then ''64 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas no Mercado Interno e de Exportacao''                   ');
      Query.SQL.Add('                                             when ''65'' then ''65 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Nao-Tributadas no Mercado Interno e de Exportacao''               ');
      Query.SQL.Add('                                             when ''66'' then ''66 - Credito Presumido - Operacao de Aquisicao Vinculada a Receitas Tributadas e Nao-Tributadas no Mercado Interno, e de Exportacao'' ');
      Query.SQL.Add('                                             when ''67'' then ''67 - Credito Presumido - Outras Operacoes''                                                                                           ');
      Query.SQL.Add('                                             when ''70'' then ''70 - Operacao de Aquisicao sem Direito a Credito''                                                                                    ');
      Query.SQL.Add('                                             when ''71'' then ''71 - Operacao de Aquisicao com Isencao''                                                                                              ');
      Query.SQL.Add('                                             when ''72'' then ''72 - Operacao de Aquisicao com Suspensao''                                                                                            ');
      Query.SQL.Add('                                             when ''73'' then ''73 - Operacao de Aquisicao a Aliquota Zero''                                                                                          ');
      Query.SQL.Add('                                             when ''74'' then ''74 - Operacao de Aquisicao sem Incidencia da Contribuicao''                                                                           ');
      Query.SQL.Add('                                             when ''75'' then ''75 - Operacao de Aquisicao por Substituicao Tributaria''                                                                              ');
      Query.SQL.Add('                                             when ''98'' then ''98 - Outras Operacoes de Entrada''                                                                                                    ');
      Query.SQL.Add('                                             when ''99'' then ''99 - Outras Operacoes''                                                                                                               ');
      Query.SQL.Add('    end as prdt_pis_cst_sai,                                                                                                                                                                    ');
      Query.SQL.Add('    case tb_cupom_fiscal_item.cfii_tributacao when ''F'' then ''5405''                                                          ');
      Query.SQL.Add('                                              else ''5102''                                                                     ');
      Query.SQL.Add('    end as cfii_cfop,                                                                                                           ');
      Query.SQL.Add('    sum(coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as cfii_valor_total,                                                ');
      Query.SQL.Add('    sum(coalesce(tb_cupom_fiscal_item.cfii_sub_total, 0)) as cfii_sub_total,                                                ');
      Query.SQL.Add('    sum(coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0)) as cfii_base_icms,                                                  ');
      Query.SQL.Add('    sum(coalesce(tb_cupom_fiscal_item.cfii_icms_valor, 0)) as cfii_icms_valor,                                                  ');
      Query.SQL.Add('    case when coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) > 0 then round(sum((coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0) * coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0)) / 100), 2)     ');
      Query.SQL.Add('                                                                    else round(sum(coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0)), 2)                                                                  ');
      Query.SQL.Add('    end as cfii_pis_saida,                                                                                                                                                                                  ');
      Query.SQL.Add('    case when coalesce(tb_produto_tributo.prdt_pis_aliq_sai, 0) > 0 then round(sum((coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0) * coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0)) / 100), 2) ');
      Query.SQL.Add('                                                                    else round(sum(coalesce(tb_produto_tributo.prdt_confins_aliq_sai, 0)), 2)                                                              ');
      Query.SQL.Add('    end as cfii_cofins_saida                                                                                                                                                                                ');
      Query.SQL.Add(' from tb_produto                                                                                                                                                                                           ');
      Query.SQL.Add('    left outer join tb_produto_tributo on (tb_produto.prd_empresa = tb_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produto_tributo.prdt_produto)                                             ');
      Query.SQL.Add('    left outer join tb_cupom_fiscal_item on (tb_produto.prd_empresa = tb_cupom_fiscal_item.cfii_empresa) and (tb_produto.prd_id = tb_cupom_fiscal_item.cfii_produto)                                       ');
      Query.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)                             ');
      Query.SQL.Add(' where                                                                                                                                                                                                     ');
      Query.SQL.Add('    (                                                                                                                                                                                                      ');
      Query.SQL.Add('       (tb_produto.prd_empresa = :prd_empresa)                                     ');
      Query.SQL.Add('     and                                                                           ');
      Query.SQL.Add('       (tb_cupom_fiscal.cfi_dt_emissao between :datainicial and :datafinal)        ');
      Query.SQL.Add('     and                                                                           ');
      Query.SQL.Add('       (tb_cupom_fiscal.cfi_situacao = ''F'')                                      ');
      Query.SQL.Add('     and                                                                           ');
      Query.SQL.Add('       (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                               ');
      Query.SQL.Add('    )                                                                              ');
      Query.SQL.Add(' group by tb_produto_tributo.prdt_pis_cst_sai,                                     ');
      Query.SQL.Add('          cfii_cfop,                                                               ');
      Query.SQL.Add('          tb_produto_tributo.prdt_pis_aliq_sai                                     ');
      Query.SQL.Add(' order by tb_produto_tributo.prdt_pis_cst_sai                                      ');                                                                    ;
      Query.ParamByName('prd_empresa').AsInteger := TGlobal.GetInstance.EmpId;
      Query.ParamByName('datainicial').AsDate    := vDataInicial;
      Query.ParamByName('datafinal').AsDate      := vDataFinal;
      Query.Open;
      if (Query.RecordCount > 0) then
      begin
        Query.First;
        while not (Query.Eof) do
        begin
          if not(fdmFaturamento.Locate('FAT_TIPO; FAT_CST; FAT_CFOP', VarArrayOf(['SAÍDAS',
                                                                                  Query.FieldByName('prdt_pis_cst_sai').AsString,
                                                                                  Query.FieldByName('cfii_cfop').AsString]), []))
          then
          begin
            fdmFaturamento.Insert;
              fdqryFaturamentoFAT_TIPO.AsString         := 'SAÍDAS';
              fdqryFaturamentoFAT_CST.AsString          := UpperCase(Query.FieldByName('prdt_pis_cst_sai').AsString);
              fdqryFaturamentoFAT_CFOP.AsString         := Query.FieldByName('cfii_cfop').AsString;
              fdqryFaturamentoFAT_VLR_TOTAL.AsCurrency  := Query.FieldByName('cfii_valor_total').AsCurrency;
              fdqryFaturamentoFAT_BASE_ICMS.AsCurrency  := Query.FieldByName('cfii_base_icms').AsCurrency;
              fdqryFaturamentoFAT_VLR_ICMS.AsCurrency   := Query.FieldByName('cfii_icms_valor').AsCurrency;
              fdqryFaturamentoFAT_VLR_PIS.AsCurrency    := Query.FieldByName('cfii_pis_saida').AsCurrency;
              fdqryFaturamentoFAT_VLR_COFINS.AsCurrency := Query.FieldByName('cfii_cofins_saida').AsCurrency;
            fdmFaturamento.Post;
          end
          else
          begin
            fdmFaturamento.Edit;
              fdqryFaturamentoFAT_VLR_TOTAL.AsCurrency  := fdqryFaturamentoFAT_VLR_TOTAL.AsCurrency + Query.FieldByName('cfii_valor_total').AsCurrency;
              fdqryFaturamentoFAT_BASE_ICMS.AsCurrency  := fdqryFaturamentoFAT_BASE_ICMS.AsCurrency + Query.FieldByName('cfii_base_icms').AsCurrency;
              fdqryFaturamentoFAT_VLR_ICMS.AsCurrency   := fdqryFaturamentoFAT_VLR_ICMS.AsCurrency + Query.FieldByName('cfii_icms_valor').AsCurrency;
              fdqryFaturamentoFAT_VLR_PIS.AsCurrency    := fdqryFaturamentoFAT_VLR_PIS.AsCurrency + Query.FieldByName('cfii_pis_saida').AsCurrency;
              fdqryFaturamentoFAT_VLR_COFINS.AsCurrency := fdqryFaturamentoFAT_VLR_COFINS.AsCurrency + Query.FieldByName('cfii_cofins_saida').AsCurrency;
            fdmFaturamento.Post;
          end;
          Query.Next;
        end;
      end;
    end;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmRelFaturamentoPisCofins.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelFaturamentoPisCofins.GerarRelatorio;
begin
  try
    with frxFaturamento do
    begin
      variables['vTituloRelatorio'] := QuotedStr('Listagem Faturamento de PIS e COFINS');
      variables['vDescFiltros']     := QuotedStr(vDesFiltro);
      variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
      variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                      '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                      '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
      ShowReport();
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelFaturamentoPisCofins.PreencherFiltros;
begin
  vDataInicial := 0;
  vDataFinal   := 0;
  vEntrada     := IfThen(chkEntrada.Checked = True, 'S', 'N');
  vSaida       := IfThen(chkSaida.Checked = True, 'S', 'N');
  vCupom       := IfThen(chkCupom.Checked = True, 'S', 'N');
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
  vDesFiltro   := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
end;

end.
