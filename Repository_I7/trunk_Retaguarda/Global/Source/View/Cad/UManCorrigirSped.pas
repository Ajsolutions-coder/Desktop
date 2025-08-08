unit UManCorrigirSped;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  Vcl.StdCtrls, JvExStdCtrls, JvCombobox, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.StrUtils,
  DB, FireDAC.Comp.Client, system.DateUtils, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, ACBrUtil, Vcl.Mask,
  JvExMask, JvToolEdit, cxProgressBar;

type
  TfrmManCorrigirSped = class(TFrmManPadrao)
    grpPeriodo: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pbStatus: TcxProgressBar;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure FiltrarDados();
    procedure CalcularValorRateado(pECF, pIdCupom: Integer);
    procedure CalcularValorAlquota(pIdCupom: Integer; pTipo, pPorcentagem: String);
    procedure CalcularRateioItem(pIdCupom: Integer; pValor, pTotal: Currency; pTipo, pTributacao: string);
    procedure AtualizaValorRateio(pIdCupom, pSequencial: Integer; pTipo: string; pValor: Currency);
    function CalcularDiferencaValor(pIdCupom: integer; pValor: Currency; pTipo: string): Currency;
    function RetornoMaiorTotalizador(pIdCupom: integer): string;
    procedure AplicaValorDiferencaTotalizador(pIdCupom: integer; pValor: Currency; pTipo: string);

  public
    { Public declarations }
  end;

var
  frmManCorrigirSped: TfrmManCorrigirSped;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UDMBase, UDMCupomFiscal;

procedure TfrmManCorrigirSped.AplicaValorDiferencaTotalizador(pIdCupom: integer;
  pValor: Currency; pTipo: string);
var
  QueryAliq: TFDQuery;
  vValor: Currency;
begin
  QueryAliq             := TFDQuery.Create(nil);
  QueryAliq.Connection  := DMBase.fdconBase;
  QueryAliq.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Pego o item com maior valor para calcular com a diferença
  QueryAliq.SQL.Clear;
  QueryAliq.SQL.Add('  select first 1                                                                         ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_sequencial,                                                  ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_valor_total,                                                 ');
  QueryAliq.SQL.Add('  coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0) as cfii_desconto_rateado,      ');
  QueryAliq.SQL.Add('  coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0) as cfii_acrescimo_rateado     ');
  QueryAliq.SQL.Add(' from tb_cupom_fiscal_item                                                               ');
  QueryAliq.SQL.Add(' where                                                                                   ');
  QueryAliq.SQL.Add('   (                                                                                     ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                 ');
  QueryAliq.SQL.Add('    and                                                                                  ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                       ');
  QueryAliq.SQL.Add('    and                                                                                  ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                 ');
  QueryAliq.SQL.Add('    and                                                                                  ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao)                           ');
  QueryAliq.SQL.Add('   )                                                                                     ');
  QueryAliq.SQL.Add(' order by tb_cupom_fiscal_item.cfii_valor_total desc                                     ');
  QueryAliq.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  QueryAliq.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryAliq.ParamByName('cfii_tributacao').AsString := RetornoMaiorTotalizador(pIdCupom);
  QueryAliq.Open;
  if (QueryAliq.RecordCount > 0) then
  begin
    if pTipo = 'D' then
      vValor := QueryAliq.FieldByName('cfii_desconto_rateado').AsCurrency + pValor
    else
    if pTipo = 'A' then
      vValor := QueryAliq.FieldByName('cfii_acrescimo_rateado').AsCurrency + pValor;
    //Lanço o valor no item
    AtualizaValorRateio(pIdCupom,
                        QueryAliq.FieldByName('cfii_sequencial').AsInteger,
                        pTipo,
                        vValor);
  end;
end;

procedure TfrmManCorrigirSped.AtualizaValorRateio(pIdCupom,
  pSequencial: Integer; pTipo: string; pValor: Currency);
var
  QueryRateio: TFDQuery;
begin
  QueryRateio         := TFDQuery.Create(nil);
  QueryRateio.Connection  := DMBase.fdconBase;
  QueryRateio.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryRateio.SQL.Clear;
  QueryRateio             := TFDQuery.Create(nil);
  QueryRateio.Connection  := DMBase.fdconBase;
  QueryRateio.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryRateio.SQL.Clear;
  QueryRateio.SQL.Add(' UPDATE tb_cupom_fiscal_item                                   ');

  if (pTipo = 'D') then
    QueryRateio.SQL.Add('    SET tb_cupom_fiscal_item.cfii_desconto_rateado = :pValor   ')
  else
    QueryRateio.SQL.Add('    SET tb_cupom_fiscal_item.cfii_acrescimo_rateado = :pValor   ');

  QueryRateio.SQL.Add(' where                                                         ');
  QueryRateio.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)       ');
  QueryRateio.SQL.Add('   and                                                         ');
  QueryRateio.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)       ');
  QueryRateio.SQL.Add('   and                                                         ');
  QueryRateio.SQL.Add('     (tb_cupom_fiscal_item.cfii_sequencial = :cfii_sequencial) ');
  QueryRateio.ParamByName('cfii_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
  QueryRateio.ParamByName('cfii_id').AsInteger         := pIdCupom;
  QueryRateio.ParamByName('cfii_sequencial').AsInteger := pSequencial;
  QueryRateio.ParamByName('pValor').AsCurrency         := pValor;
  QueryRateio.ExecSQL;
  QueryRateio.Close;
end;

procedure TfrmManCorrigirSped.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManCorrigirSped.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    FiltrarDados;
    MessageDlg('Dados corrigidos com sucesso.', mtInformation, [mbOK], 0);
  except
    raise Exception.Create('Erro ao corrigir os dados.');
  end;
end;

function TfrmManCorrigirSped.CalcularDiferencaValor(pIdCupom: integer;
  pValor: Currency; pTipo: string): Currency;
var
  QueryValor, QueryAliq, QueryItem, QueryRateio: TFDQuery;
  vDiferenca: Currency;
begin
  QueryValor             := TFDQuery.Create(nil);
  QueryValor.Connection  := DMBase.fdconBase;
  QueryValor.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Somo o valor rateado no cupom
  QueryValor.SQL.Clear;
  QueryValor.SQL.Add(' select                                                                                    ');

  if (pTipo = 'D') then
    QueryValor.SQL.Add('     Sum(coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) as Total_rateado       ')
  else
    QueryValor.SQL.Add('     Sum(coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) as Total_rateado      ');

  QueryValor.SQL.Add(' from tb_cupom_fiscal_item                                                                 ');
  QueryValor.SQL.Add(' where                                                                                     ');
  QueryValor.SQL.Add('    ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                   ');
  QueryValor.SQL.Add(' and                                                                                       ');
  QueryValor.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id))                                   ');
  QueryValor.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  QueryValor.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryValor.Open;

  if (QueryValor.RecordCount > 0) then
    Result := (pValor - QueryValor.FieldByName('Total_rateado').AsCurrency)
  else
    Result := 0;
end;

procedure TfrmManCorrigirSped.CalcularRateioItem(pIdCupom: Integer; pValor,
  pTotal: Currency; pTipo, pTributacao: string);
var
  QueryItem: TFDQuery;
  vPercentagem: Double;
  vValor, vAcumulado, vDiferenca: Currency;
  vContador: Integer;
begin
  vValor       := 0;
  vAcumulado   := 0;
  vPercentagem := 0;
  vContador    := 0;
  QueryItem         := TFDQuery.Create(nil);
  QueryItem.Connection  := DMBase.fdconBase;
  QueryItem.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryItem.SQL.Clear;
  QueryItem.SQL.Add('Select                                                                   ');
  QueryItem.SQL.Add('    tb_cupom_fiscal_item.cfii_tributacao,                                ');
  QueryItem.SQL.Add('    tb_cupom_fiscal_item.cfii_sequencial,                                ');
  QueryItem.SQL.Add('    tb_cupom_fiscal_item.cfii_valor_total                                ');
  QueryItem.SQL.Add('from tb_cupom_fiscal_item                                                ');
  QueryItem.SQL.Add('where                                                                    ');
  QueryItem.SQL.Add('    (                                                                    ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)                ');
  QueryItem.SQL.Add('     and                                                                 ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)               ');
  QueryItem.SQL.Add('     and                                                                 ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao)         ');
  QueryItem.SQL.Add('     and                                                                 ');
  QueryItem.SQL.Add('       (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                     ');
  QueryItem.SQL.Add('    )                                                                    ');
  QueryItem.SQL.Add(' order by tb_cupom_fiscal_item.cfii_valor_total                          ');

  QueryItem.ParamByName('cfi_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
  QueryItem.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryItem.ParamByName('cfii_tributacao').AsString := pTributacao;
  QueryItem.Open;
  if (QueryItem.RecordCount > 0) then
  begin
    QueryItem.Last;
    QueryItem.First;
    //Calculo a porcentagem
    vPercentagem := pValor / pTotal;
    while not(QueryItem.Eof) do
    begin
      //Contador de registros
      vContador := vContador + 1;
      //Calculo o valor da operação
      vValor := tglobal.GetInstance.Arredondar((vPercentagem *
                                                QueryItem.FieldByName('cfii_valor_total').AsCurrency), 2);
      //Acumulo o valor aplicado
      vAcumulado := vAcumulado + vValor;
      //Verifico se a diferença do acumulado para o valor calculado
      if (vContador = QueryItem.RecordCount) then
      begin
        if (vAcumulado > pValor) then
        begin
          vDiferenca := (vAcumulado - pValor);
          vValor := vValor - vDiferenca;
        end
        else
        if (vAcumulado < pValor) then
        begin
          vDiferenca := (pValor - vAcumulado);
          vValor := vValor + vDiferenca;
        end;
      end;
      //Salvo o valor no item
      AtualizaValorRateio(pIdCupom,
                          QueryItem.FieldByName('cfii_sequencial').AsInteger,
                          pTipo,
                          vValor);
      QueryItem.Next;
    end;
  end;
end;

procedure TfrmManCorrigirSped.CalcularValorAlquota(pIdCupom: Integer; pTipo,
  pPorcentagem: String);
var
  QueryAliq: TFDQuery;
  vValorCalculado: Double;
begin
  QueryAliq         := TFDQuery.Create(nil);
  QueryAliq.Connection  := DMBase.fdconBase;
  QueryAliq.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryAliq.SQL.Clear;
  QueryAliq.SQL.Add('Select                                                                   ');
  QueryAliq.SQL.Add('    tb_cupom_fiscal_item.cfii_tributacao,                                ');
  QueryAliq.SQL.Add('    Sum(tb_cupom_fiscal_item.cfii_valor_total) as total_item             ');
  QueryAliq.SQL.Add('from tb_cupom_fiscal_item                                                ');
  QueryAliq.SQL.Add('where                                                                    ');
  QueryAliq.SQL.Add('    (                                                                    ');
  QueryAliq.SQL.Add('       (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)                ');
  QueryAliq.SQL.Add('     and                                                                 ');
  QueryAliq.SQL.Add('       (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)               ');
  QueryAliq.SQL.Add('     and                                                                 ');
  QueryAliq.SQL.Add('       (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                     ');
  QueryAliq.SQL.Add('    )                                                                    ');
  QueryAliq.SQL.Add('group by tb_cupom_fiscal_item.cfii_tributacao                            ');
  QueryAliq.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  QueryAliq.ParamByName('cfii_id').AsInteger     := pIdCupom;
  QueryAliq.Open;
  if (QueryAliq.RecordCount > 0) then
  begin
    QueryAliq.First;
    while not(QueryAliq.Eof) do
    begin
      //Calculo o valor
      vValorCalculado := TruncTo((StrToFloat(pPorcentagem) * QueryAliq.FieldByName('total_item').AsCurrency), 2);
      //Aplico o calculo nos itens
      CalcularRateioItem(pIdCupom,
                         vValorCalculado,
                         QueryAliq.FieldByName('total_item').AsCurrency,
                         pTipo,
                         QueryAliq.FieldByName('cfii_tributacao').AsString);
      QueryAliq.Next;
    end;
  end;
  QueryAliq.Close;
end;

procedure TfrmManCorrigirSped.CalcularValorRateado(pECF, pIdCupom: Integer);
var
  QueryCupom: TFDQuery;
  vTipo, vPercAplicado, vTributacao: string;
  vValor, vDiferenca: Currency;
begin
  vTipo         := EmptyStr;
  vPercAplicado := EmptyStr;
  vTributacao   := EmptyStr;
  vValor        := 0;
  QueryCupom         := TFDQuery.Create(nil);
  QueryCupom.Connection  := DMBase.fdconBase;
  QueryCupom.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  QueryCupom.SQL.Clear;
  QueryCupom.SQL.Add(' Select                                                                                                                                              ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_id,                                                                                                                            ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_desconto_total,                                                                                                                ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_acrescimo_total,                                                                                                               ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_valor_total,                                                                                                                   ');
  QueryCupom.SQL.Add('  tb_cupom_fiscal.cfi_sub_total                                                                                                                      ');
  QueryCupom.SQL.Add(' from tb_cupom_fiscal                                                                                                                                ');
  QueryCupom.SQL.Add(' where                                                                                                                                               ');
  QueryCupom.SQL.Add('     ((tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                                                                                                   ');
  QueryCupom.SQL.Add('   and                                                                                                                                               ');
  QueryCupom.SQL.Add('     (tb_cupom_fiscal.cfi_id = :cfi_id)                                                                                                              ');
  QueryCupom.SQL.Add('   and                                                                                                                                               ');
  QueryCupom.SQL.Add('     (tb_cupom_fiscal.cfi_ecf = :cfi_ecf))                                                                                                           ');
  QueryCupom.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  QueryCupom.ParamByName('cfi_id').AsInteger      := pIdCupom;
  QueryCupom.ParamByName('cfi_ecf').AsInteger     := pECF;
  QueryCupom.Open;
  if (QueryCupom.RecordCount > 0) then
  begin
    QueryCupom.First;
    while not(QueryCupom.Eof) do
    begin
      //Calculo porcentagem de desconto
      if (QueryCupom.FieldByName('cfi_desconto_total').AsCurrency > 0) then
      begin
        vTipo := 'D';
        vValor := QueryCupom.FieldByName('cfi_desconto_total').AsCurrency;
        vPercAplicado := FormatFloat('#########0.00000000000000', QueryCupom.FieldByName('cfi_desconto_total').AsCurrency /
                                                                  QueryCupom.FieldByName('cfi_sub_total').AsCurrency);
      end;

      //Calculo porcentagem de acrescimo
      if (QueryCupom.FieldByName('cfi_acrescimo_total').AsCurrency > 0) then
      begin
        vTipo := 'A';
        vValor := QueryCupom.FieldByName('cfi_acrescimo_total').AsCurrency;
        vPercAplicado := FormatFloat('#########0.00000000000000', QueryCupom.FieldByName('cfi_acrescimo_total').AsCurrency /
                                                                  QueryCupom.FieldByName('cfi_sub_total').AsCurrency);
      end;

      //Rateio os valores nos itens
      CalcularValorAlquota(QueryCupom.FieldByName('cfi_id').AsInteger,
                           vTipo,
                           vPercAplicado);
      //Verifica se tem diferença no valor e aplica na maior aliquota
      vDiferenca := CalcularDiferencaValor(QueryCupom.FieldByName('cfi_id').AsInteger,
                                           vValor,
                                           vTipo);
      //Verifica qual o maior valor do totalizador
      vTributacao := RetornoMaiorTotalizador(QueryCupom.FieldByName('cfi_id').AsInteger);
      //Aplico a diferença no maior totalizador
      AplicaValorDiferencaTotalizador(QueryCupom.FieldByName('cfi_id').AsInteger,
                                      vDiferenca,
                                      vTipo);
      QueryCupom.Next;
    end;
  end;
  QueryCupom.Close;
end;

procedure TfrmManCorrigirSped.FiltrarDados;
var
  Query: TFDQuery;
  x: Integer;
begin
  Query         := TFDQuery.Create(nil);
  Query.Connection  := DMBase.fdconBase;
  Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  Query.SQL.Clear;
  Query.SQL.Add('Select                                                                       ');
  Query.SQL.Add('    tb_cupom_fiscal.cfi_id,                                                  ');
  Query.SQL.Add('    tb_cupom_fiscal.cfi_ecf,                                                 ');
  Query.SQL.Add('    tb_cupom_fiscal.cfi_desconto_total,                                      ');
  Query.SQL.Add('    tb_cupom_fiscal.cfi_acrescimo_total                                      ');
  Query.SQL.Add('from tb_cupom_fiscal                                                         ');
  Query.SQL.Add('where                                                                        ');
  Query.SQL.Add('    (                                                                        ');
  Query.SQL.Add('       (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                          ');
  Query.SQL.Add('     and                                                                     ');
  Query.SQL.Add('       (tb_cupom_fiscal.cfi_situacao <> ''C'')                               ');
  Query.SQL.Add('     and                                                                     ');
  Query.SQL.Add('       (tb_cupom_fiscal.cfi_dt_emissao between :DataInicial and :DataFinal)  ');
  Query.SQL.Add('    )                                                                        ');
  Query.SQL.Add(' order by tb_cupom_fiscal.cfi_id                                             ');
  Query.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query.ParamByName('DataInicial').AsDate    := vDataInicial;
  Query.ParamByName('DataFinal').AsDate      := vDataFinal;
  Query.Open;
  if (Query.RecordCount > 0) then
  begin
    Query.Last;
    Query.First;
    x := 0;
    pbStatus.Position := 1;
    pbStatus.Properties.Min := 1;
    pbStatus.Properties.Max := Query.RecordCount;
    while not(Query.Eof) do
    begin
      //Contador
      x := x + 1;
      //
      if ((Query.FieldByName('cfi_desconto_total').AsCurrency > 0) or
         (Query.FieldByName('cfi_acrescimo_total').AsCurrency > 0))
      then
      begin
        //Rateio os valores
        CalcularValorRateado(Query.FieldByName('cfi_ecf').AsInteger,
                             Query.FieldByName('cfi_id').AsInteger);
      end;
      //Atualiza progresso
      pbStatus.Position := x;
      pbStatus.Refresh;
      //Proximo registro
      Query.Next;
    end;
  end;
end;

procedure TfrmManCorrigirSped.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.SetFocus;
end;

procedure TfrmManCorrigirSped.PreencherFiltros;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

function TfrmManCorrigirSped.RetornoMaiorTotalizador(pIdCupom: integer): string;
var
  QueryAliq: TFDQuery;
begin
  QueryAliq             := TFDQuery.Create(nil);
  QueryAliq.Connection  := DMBase.fdconBase;
  QueryAliq.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Pego a maior totalizador
  QueryAliq.SQL.Clear;
  QueryAliq.SQL.Add(' select first 1                                                                      ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_aliquota,                                                ');
  QueryAliq.SQL.Add('  tb_cupom_fiscal_item.cfii_tributacao,                                              ');
  QueryAliq.SQL.Add('  sum((coalesce(tb_cupom_fiscal_item.cfii_valor_total, 0) -                          ');
  QueryAliq.SQL.Add('      coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) +                     ');
  QueryAliq.SQL.Add('      coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0))                      ');
  QueryAliq.SQL.Add('  as total_item                                                                      ');
  QueryAliq.SQL.Add(' from tb_cupom_fiscal_item                                                           ');
  QueryAliq.SQL.Add(' where                                                                               ');
  QueryAliq.SQL.Add('   (                                                                                 ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                             ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                   ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_aliquota > 0)                                        ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                             ');
  QueryAliq.SQL.Add('    and                                                                              ');
  QueryAliq.SQL.Add('     (tb_cupom_fiscal_item.cfii_aliquota > 0)                                        ');
  QueryAliq.SQL.Add('   )                                                                                 ');
  QueryAliq.SQL.Add(' group by tb_cupom_fiscal_item.cfii_tributacao, tb_cupom_fiscal_item.cfii_aliquota   ');
  QueryAliq.SQL.Add(' order by total_item desc, tb_cupom_fiscal_item.cfii_aliquota                        ');
  QueryAliq.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
  QueryAliq.ParamByName('cfii_id').AsInteger        := pIdCupom;
  QueryAliq.Open;
  if (QueryAliq.RecordCount > 0) then
    Result := QueryAliq.FieldByName('cfii_tributacao').AsString
  else
    Result := EmptyStr;
  QueryAliq.Close;
end;

end.
