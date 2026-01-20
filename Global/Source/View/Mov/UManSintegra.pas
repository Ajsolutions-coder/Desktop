unit UManSintegra;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons, JvDBCombobox, Vcl.Mask,
  JvToolEdit, JvDBControls, FireDAC.Comp.Client,
  cxTextEdit, cxDBEdit, cxMemo, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExStdCtrls, JvCombobox,
  JvExMask, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxGDIPlusClasses, Vcl.DBCtrls,
  Vcl.Imaging.jpeg, System.DateUtils, Winapi.Windows, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, Vcl.Menus, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses;

type
  TFrmManSintegra = class(TFrmManPadrao)
    pnlInformacoes: TPanel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtSIN_DT_INICIO: TJvDBDateEdit;
    dbcbbSIN_MES: TJvDBComboBox;
    dbedtSIN_ANO: TcxDBTextEdit;
    dbedtSIN_DT_FIM: TJvDBDateEdit;
    edtCaminhoSintegra: TcxTextEdit;
    pnlOpcoes: TPanel;
    grpOpcao: TGroupBox;
    dbchkSIN_ENTRADA: TDBCheckBox;
    dbchkSIN_CUPONS: TDBCheckBox;
    grp1: TGroupBox;
    dbchkSIN_VALOR_OUTRAS: TDBCheckBox;
    btnGerarSintegra: TBitBtn;
    imgSped: TImage;
    pnlArquivo: TPanel;
    grpAquivo: TGroupBox;
    mmoArquivo: TcxMemo;
    grpGerado: TGroupBox;
    lbl10: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtSIN_DT_GERACAO: TJvDBDateEdit;
    dbedtSIN_USUARIO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    dbcbbSIN_FINALIDADE: TJvDBComboBox;
    lbl12: TLabel;
    dbedtSIN_DATA_INVENTARIO: TJvDBDateEdit;
    dbedtSIN_COD_INVENTARIO: TJvDBComboEdit;
    dbchkSIN_SAIDA: TDBCheckBox;
    lbl11: TLabel;
    dbchkSIN_CONVERTER_090: TDBCheckBox;
    dbchkSIN_SOMAR_IPI: TDBCheckBox;
    procedure btnGerarSintegraClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure CarregarCampos;
    procedure dbcbbSIN_MESExit(Sender: TObject);
    procedure dbedtSIN_ANOExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnPesquisarClick(Sender: TObject);
    procedure dbedtSIN_COD_INVENTARIOButtonClick(Sender: TObject);
    procedure dbedtSIN_COD_INVENTARIOExit(Sender: TObject);

  private
    { Private declarations }
    procedure PreencherData();
    procedure CorrigirDadosSintegra;
    procedure CorrigirValorICMSCupomItem();
    procedure CalcularDescontoAcrescimoRateado();
    procedure AcharPorcentagemDescAcre(pId, pECF: integer);
    procedure AcharTotalAliquotasCupom(pId: integer; pPercDesc, pPercAcre: Currency);
    procedure CompararReducaoZ_CupomFiscal();
    function PegaValorReducaoZ(pMovimento: TDate; pECF: Integer; pTributacao: string): Currency;
    procedure CalculaDiferencaReducaoZ(pID, pSequencial: integer; pDiferenca: Currency);
    procedure RecalcualarValorICMS();
    procedure CorrigirCOOVazio();
    procedure CarregarDadosInventario();

  public
    { Public declarations }
  end;

var
  FrmManSintegra: TFrmManSintegra;

implementation

{$R *.dfm}

uses UDMSintegra, UClassSintegra, UClassGlobal, UClassUsuario, UDMCupomFiscal,
  UDMBase, UntPesquisar, UClassInventario;

procedure TFrmManSintegra.AcharPorcentagemDescAcre(pId, pECF: integer);
var
  Query1: TFDQuery;
  vDifDesc: Currency;
  vTributacao: string;
  vSequencial: Integer;
begin
  Query1             := TFDQuery.Create(nil);
  Query1.Connection  := DMBase.fdconBase;
  Query1.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Rateio desconto e acrescimo nos itens
  Query1.SQL.Clear;
  Query1.SQL.Add(' Select                                                                                                                                              ');
  Query1.SQL.Add('  tb_cupom_fiscal.cfi_id,                                                                                                                            ');
  Query1.SQL.Add('  tb_cupom_fiscal.cfi_desconto_total,                                                                                                                ');
  Query1.SQL.Add('  tb_cupom_fiscal.cfi_acrescimo_total,                                                                                                               ');
  Query1.SQL.Add('  tb_cupom_fiscal.cfi_valor_total,                                                                                                                   ');
  Query1.SQL.Add('  tb_cupom_fiscal.cfi_sub_total,                                                                                                                     ');
  Query1.SQL.Add('  Round(((tb_cupom_fiscal.cfi_desconto_total * 100) / tb_cupom_fiscal.cfi_sub_total) - 0.005, 2) as cfi_perc_desconto,                               ');
  Query1.SQL.Add('  Round(((tb_cupom_fiscal.cfi_acrescimo_total * 100) / tb_cupom_fiscal.cfi_sub_total) - 0.005, 2) as cfi_perc_acrescimo                              ');
  Query1.SQL.Add(' from tb_cupom_fiscal                                                                                                                                ');
  Query1.SQL.Add(' where                                                                                                                                               ');
  Query1.SQL.Add('     ((tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                                                                                                   ');
  Query1.SQL.Add('   and                                                                                                                                               ');
  Query1.SQL.Add('     (tb_cupom_fiscal.cfi_id = :cfi_id)                                                                                                              ');
  Query1.SQL.Add('   and                                                                                                                                               ');
  Query1.SQL.Add('     (tb_cupom_fiscal.cfi_ecf = :cfi_ecf))                                                                                                           ');
  Query1.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query1.ParamByName('cfi_id').AsInteger      := pId;
  Query1.ParamByName('cfi_ecf').AsInteger     := pECF;
  Query1.Open;
  if (Query1.RecordCount > 0) then
  begin
    Query1.First;
    while not(Query1.Eof) do
    begin
      AcharTotalAliquotasCupom(Query1.FieldByName('cfi_id').AsInteger, Query1.FieldByName('cfi_perc_desconto').AsCurrency, Query1.FieldByName('cfi_perc_acrescimo').AsCurrency);
      Query1.Next;
    end;
  end;
  Query1.Close;
  //Somando os itens para achar total desconto e diminuir com o total aplicado
  Query1.SQL.Clear;
  Query1.SQL.Add(' select                                                                                                                                                                        ');
  Query1.SQL.Add('     (Sum(coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) - coalesce(tb_cupom_fiscal.cfi_desconto_total, 0)) as cfii_diferenca_rateado                                                          ');
  Query1.SQL.Add(' from tb_cupom_fiscal_item                                                                                                                                                     ');
  Query1.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id) ');
  Query1.SQL.Add(' where                                                                                                                                                                         ');
  Query1.SQL.Add('    ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                                                       ');
  Query1.SQL.Add(' and                                                                                                                                                                           ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                                                                                                        ');
  Query1.SQL.Add(' and                                                                                                                                                                           ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_situacao <> ''C''))                                                                                                                             ');
  Query1.SQL.Add(' group by tb_cupom_fiscal.cfi_desconto_total                                                                                                                                   ');
  Query1.ParamByName('cfii_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
  Query1.ParamByName('cfii_id').AsInteger := pId;
  Query1.Open;
  if (Query1.RecordCount > 0) then
    vDifDesc := Query1.FieldByName('cfii_diferenca_rateado').AsCurrency;
  Query1.Close;
  //Somando valor total das Aliquotas
  Query1.SQL.Clear;
  Query1.SQL.Add(' select first 1                                                                                                                                                                 ');
  Query1.SQL.Add('     tb_cupom_fiscal_item.cfii_tributacao,                                                                                                                                      ');
  Query1.SQL.Add('     sum(tb_cupom_fiscal_item.cfii_valor_total) as cfii_total                                                                                                                   ');
  Query1.SQL.Add(' from tb_cupom_fiscal_item                                                                                                                                                      ');
  Query1.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)  ');
  Query1.SQL.Add(' where                                                                                                                                                                          ');
  Query1.SQL.Add('    ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                                                        ');
  Query1.SQL.Add(' and                                                                                                                                                                            ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                                                                                                         ');
  Query1.SQL.Add(' and                                                                                                                                                                            ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_situacao <> ''C''))                                                                                                                              ');
  Query1.SQL.Add(' group by tb_cupom_fiscal_item.cfii_tributacao                                                                                                                                  ');
  Query1.SQL.Add(' order by cfii_total desc                                                                                                                                                       ');
  Query1.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query1.ParamByName('cfii_id').AsInteger := pId;
  Query1.Open;
  if (Query1.RecordCount > 0) then
    vTributacao := Query1.FieldByName('cfii_tributacao').AsString;
  Query1.Close;
  //Pegando a maior soma das aliquotas
  Query1.SQL.Clear;
  Query1.SQL.Add(' select first 1                                                                                                                                                                 ');
  Query1.SQL.Add('     tb_cupom_fiscal_item.cfii_sequencial,                                                                                                                                      ');
  Query1.SQL.Add('     sum(tb_cupom_fiscal_item.cfii_valor_total) as cfii_total                                                                                                                   ');
  Query1.SQL.Add(' from tb_cupom_fiscal_item                                                                                                                                                      ');
  Query1.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)  ');
  Query1.SQL.Add(' where                                                                                                                                                                          ');
  Query1.SQL.Add('    ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                                                        ');
  Query1.SQL.Add(' and                                                                                                                                                                            ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                                                                                                         ');
  Query1.SQL.Add('   and                                                                                                                                                                          ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao)                                                                                                                   ');
  Query1.SQL.Add(' and                                                                                                                                                                            ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_situacao <> ''C''))                                                                                                                              ');
  Query1.SQL.Add(' group by tb_cupom_fiscal_item.cfii_sequencial                                                                                                                                  ');
  Query1.SQL.Add(' order by cfii_total desc                                                                                                                                                       ');
  Query1.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query1.ParamByName('cfii_id').AsInteger := pId;
  Query1.ParamByName('cfii_tributacao').AsString := vTributacao;
  Query1.Open;
  if (Query1.RecordCount > 0) then
    vSequencial := Query1.FieldByName('cfii_sequencial').AsInteger;
  Query1.Close;
  //Aplicando a diferença no total do desconto
  Query1.SQL.Clear;
  Query1.SQL.Add(' UPDATE tb_cupom_fiscal_item                                                                                                                 ');
  Query1.SQL.Add(' SET tb_cupom_fiscal_item.cfii_desconto_rateado = (coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0) + (:pDifDesc))                                 ');
  Query1.SQL.Add(' where                                                                                                                                       ');
  Query1.SQL.Add('     ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                    ');
  Query1.SQL.Add('   and                                                                                                                                       ');
  Query1.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                                                                     ');
  Query1.SQL.Add('   and                                                                                                                                       ');
  Query1.SQL.Add('     (tb_cupom_fiscal_item.cfii_sequencial = :cfii_sequencial)                                                                               ');
  Query1.SQL.Add(' and                                                                                                                                         ');
  Query1.SQL.Add('    (tb_cupom_fiscal_item.cfii_situacao <> ''C''))                                                                                           ');
  Query1.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query1.ParamByName('cfii_id').AsInteger := pId;
  Query1.ParamByName('cfii_sequencial').AsInteger := vSequencial;
  Query1.ParamByName('pDifDesc').AsCurrency := vDifDesc;
  Query1.ExecSQL;
  Query1.Close;
  // Comitar
  if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
    DMCupomFiscal.fdtrnsCupomFiscal.Commit;
end;

procedure TFrmManSintegra.AcharTotalAliquotasCupom(pId: integer; pPercDesc,
  pPercAcre: Currency);
var
  Query2, Query2_1: TFDQuery;
  vValorDesconto, vDiferenca: Currency;
  vSequenciaItem: integer;
begin
  Query2               := TFDQuery.Create(nil);
  Query2.Connection    := DMBase.fdconBase;
  Query2.Transaction   := DMCupomFiscal.fdtrnsCupomFiscal;
  Query2_1             := TFDQuery.Create(nil);
  Query2_1.Connection  := DMBase.fdconBase;
  Query2_1.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
  //Rateio desconto e acrescimo nos itens
  Query2.SQL.Clear;
  Query2.SQL.Add('Select                                                                   ');
  Query2.SQL.Add('    tb_cupom_fiscal_item.cfii_tributacao,                                ');
  Query2.SQL.Add('    Sum(tb_cupom_fiscal_item.cfii_valor_total) as total_item             ');
  Query2.SQL.Add('from tb_cupom_fiscal_item                                                ');
  Query2.SQL.Add('where                                                                    ');
  Query2.SQL.Add('    (                                                                    ');
  Query2.SQL.Add('       (tb_cupom_fiscal_item.cfii_empresa = :cfi_empresa)                ');
  Query2.SQL.Add('     and                                                                 ');
  Query2.SQL.Add('       (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)               ');
  Query2.SQL.Add('     and                                                                 ');
  Query2.SQL.Add('       (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                     ');
  Query2.SQL.Add('    )                                                                    ');
  Query2.SQL.Add('group by tb_cupom_fiscal_item.cfii_tributacao                            ');
  Query2.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Query2.ParamByName('cfii_id').AsInteger     := pId;
  Query2.Open;
  if (Query2.RecordCount > 0) then
  begin
    Query2.First;
    while not(Query2.Eof) do
    begin
      //Pego o valor do desconto
      vValorDesconto := TGlobal.GetInstance.Arredondar(((Query2.FieldByName('Total_item').AsCurrency * pPercDesc) / 100) - 0.005, 2);
      //Rateio o valor nos itens do cupom
      Query2_1.SQL.Clear;
      Query2_1.SQL.Add(' UPDATE tb_cupom_fiscal_item                                                                                                                 ');
      Query2_1.SQL.Add(' SET tb_cupom_fiscal_item.cfii_desconto_rateado = Round((((tb_cupom_fiscal_item.cfii_valor_total * Cast(:pDesconto as Numeric(15,2))) / 100) - 0.005), 2)           ');
      Query2_1.SQL.Add(' where                                                                                                                                       ');
      Query2_1.SQL.Add('     ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                    ');
      Query2_1.SQL.Add('   and                                                                                                                                       ');
      Query2_1.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                                                                     ');
      Query2_1.SQL.Add('   and                                                                                                                                       ');
      Query2_1.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                           ');
      Query2_1.SQL.Add('   and                                                                                                                                       ');
      Query2_1.SQL.Add('     (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao))                                                                              ');
      Query2_1.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
      Query2_1.ParamByName('cfii_id').AsInteger        := pId;
      Query2_1.ParamByName('cfii_tributacao').AsString := Query2.FieldByName('cfii_tributacao').AsString;
      Query2_1.ParamByName('pDesconto').AsCurrency     := pPercDesc;
      Query2_1.ExecSQL;
      Query2_1.Close;
      // Comitar
      if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
        DMCupomFiscal.fdtrnsCupomFiscal.Commit;
      //Somo o desconto rateado no cupom
      Query2_1.SQL.Clear;
      Query2_1.SQL.Add(' select                                                                       ');
      Query2_1.SQL.Add('     Sum(coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) as Total_rateado         ');
      Query2_1.SQL.Add(' from tb_cupom_fiscal_item                                                    ');
      Query2_1.SQL.Add(' where                                                                        ');
      Query2_1.SQL.Add('    ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                      ');
      Query2_1.SQL.Add(' and                                                                          ');
      Query2_1.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                       ');
      Query2_1.SQL.Add(' and                                                                          ');
      Query2_1.SQL.Add('    (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                             ');
      Query2_1.SQL.Add(' and                                                                          ');
      Query2_1.SQL.Add('    (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao))                ');
      Query2_1.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
      Query2_1.ParamByName('cfii_id').AsInteger        := pId;
      Query2_1.ParamByName('cfii_tributacao').AsString := Query2.FieldByName('cfii_tributacao').AsString;
      Query2_1.Open;
        //Acho a diferença na soma
        vDiferenca := (vValorDesconto - Query2_1.FieldByName('Total_rateado').AsCurrency) ;
      Query2_1.Close;
      if (vDiferenca <> 0) then
      begin
        //Pego o item com maior valor para calcular com a diferença
        Query2_1.SQL.Clear;
        Query2_1.SQL.Add(' select first 1                                                              ');
        Query2_1.SQL.Add('     tb_cupom_fiscal_item.cfii_sequencial,                                   ');
        Query2_1.SQL.Add('     sum(tb_cupom_fiscal_item.cfii_valor_total) as cfii_total                ');
        Query2_1.SQL.Add(' from tb_cupom_fiscal_item                                                   ');
        Query2_1.SQL.Add(' where                                                                       ');
        Query2_1.SQL.Add('    ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                     ');
        Query2_1.SQL.Add(' and                                                                         ');
        Query2_1.SQL.Add('    (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                      ');
        Query2_1.SQL.Add(' and                                                                         ');
        Query2_1.SQL.Add('    (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                            ');
        Query2_1.SQL.Add('   and                                                                       ');
        Query2_1.SQL.Add('     (tb_cupom_fiscal_item.cfii_tributacao = :cfii_tributacao))              ');
        Query2_1.SQL.Add(' group by tb_cupom_fiscal_item.cfii_sequencial                               ');
        Query2_1.SQL.Add(' order by cfii_total desc                                                    ');
        Query2_1.ParamByName('cfii_empresa').AsInteger   := TGlobal.GetInstance.EmpId;
        Query2_1.ParamByName('cfii_id').AsInteger        := pId;
        Query2_1.ParamByName('cfii_tributacao').AsString := Query2.FieldByName('cfii_tributacao').AsString;
        Query2_1.Open;
          //Pego a sequencia do item para filtrar na query
          vSequenciaItem := Query2_1.FieldByName('cfii_sequencial').AsInteger;
        Query2_1.Close;
        //Calculo o desconto com a diferença
        Query2_1.SQL.Clear;
        Query2_1.SQL.Add(' UPDATE tb_cupom_fiscal_item                                                                                                                 ');
        Query2_1.SQL.Add(' SET tb_cupom_fiscal_item.cfii_desconto_rateado = (coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0) + (:pDiferenca))                   ');
        Query2_1.SQL.Add(' where                                                                                                                                       ');
        Query2_1.SQL.Add('     ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                    ');
        Query2_1.SQL.Add('   and                                                                                                                                       ');
        Query2_1.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id)                                                                                     ');
        Query2_1.SQL.Add('   and                                                                                                                                       ');
        Query2_1.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                           ');
        Query2_1.SQL.Add('   and                                                                                                                                       ');
        Query2_1.SQL.Add('     (tb_cupom_fiscal_item.cfii_sequencial = :cfii_sequencial))                                                                              ');
        Query2_1.ParamByName('cfii_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
        query2_1.ParamByName('pDiferenca').AsCurrency     := vDiferenca;
        Query2_1.ParamByName('cfii_id').AsInteger         := pId;
        Query2_1.ParamByName('cfii_sequencial').AsInteger := vSequenciaItem;
        Query2_1.ExecSQL;
        Query2_1.Close;
        // Comitar
        if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
          DMCupomFiscal.fdtrnsCupomFiscal.Commit;
      end;
      Query2.Next;
    end;
  end;
  Query2.Close;
end;

procedure TFrmManSintegra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Sintegra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSintegra.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSintegra.fdqryTB_SINTEGRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSintegra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Sintegra?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSintegra.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSintegra.fdqryTB_SINTEGRA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSintegra.btnGerarSintegraClick(Sender: TObject);
var
  Hint: THintWindow;
  vMsg: string;
begin
  inherited;
  try
    if (TGlobal.GetInstance.EmpCaminhoDocFiscais = EmptyStr) then
      raise Exception.Create('Não foi informado o Caminho dos Documento Fiscais na Empresa - VERIFIQUE');
    if (not (DirectoryExists(TGlobal.GetInstance.EmpCaminhoDocFiscais))) then
      raise Exception.Create('Caminho dos Documento Fiscais informado na Empresa não existe - VERIFIQUE');
    if (dbedtSIN_DT_INICIO.Date > dbedtSIN_DT_FIM.Date) then
      raise Exception.Create('Data inicial não pode ser maior que a Final');
    // Verifico se tem algum dia sem redução Z
    vMsg := UClassSintegra.VerificaMovimento(dbedtSIN_DT_INICIO.Date, dbedtSIN_DT_FIM.Date);

    if (DMSintegra.fdqryTB_SINTEGRASIN_CUPONS.AsString = 'S') then
    begin
      if (vMsg <> EmptyStr) then
      begin
        if (MessageDlg('Segue relação de Redução Z que faltam no sistema:'
                       + sLineBreak
                       + sLineBreak
                       + vMsg
                       + sLineBreak
                       + 'Deseja continuar?', mtError, mbYesNo, 0) = mrNo)
        then
          Exit;
      end;
    end;

    Hint := TGlobal.GetInstance.MensagemAviso('Gerando Arquivo Sintegra ', 1000);

    try
      if (DMSintegra.fdqryTB_SINTEGRASIN_ATUALIZADO.AsString <> 'S') then
        CorrigirDadosSintegra;

      UClassSintegra.GerarSintegra(dbedtSIN_DT_INICIO.Date,
                                   dbedtSIN_DT_FIM.Date,
                                   dbedtSIN_DATA_INVENTARIO.Date,
                                   dbcbbSIN_MES.ItemIndex + 1,
                                   StrToInt(dbedtSIN_ANO.Text),
                                   DMSintegra.fdqryTB_SINTEGRASIN_FINALIDADE.AsString);

      UClassSintegra.AtualizarDadosGeracaoSintegra;
    finally
      FreeAndNil(Hint);
    end;
    MessageDlg('Arquivo "Sintegra' + '-' + TGlobal.GetInstance.EmpCnpj + '-' + FormatFloat('00', (dbcbbSIN_MES.ItemIndex + 1)) + '-' + FormatFloat('0000', StrToInt(dbedtSIN_ANO.Text)) + '.txt" Gerado com Sucesso!!!',mtInformation,[mbOk],0);
    CarregarCampos;
  except on E: exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
    end;
  end;
end;

procedure TFrmManSintegra.btnPesquisarClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMSintegra.fdqryPESQUISA_INVENTARIO, 560, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Invetários';
    if (FrmPesquisar.ShowModal = mrOk) then
      DMSintegra.fdqryTB_SINTEGRASIN_DATA_INVENTARIO.AsDateTime := DMSintegra.fdqryPESQUISA_INVENTARIOINV_DATA.AsDateTime;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManSintegra.CalculaDiferencaReducaoZ(pID, pSequencial: integer;
  pDiferenca: Currency);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_cupom_fiscal_item                                                                                                                 ');
    Query.SQL.Add(' SET tb_cupom_fiscal_item.cfii_desconto_rateado = (coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0) + Cast(:pDiferenca as Numeric(15,2)))          ');
    Query.SQL.Add(' where                                                                                                                                       ');
    Query.SQL.Add('     ((tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                    ');
    Query.SQL.Add('   and                                                                                                                                       ');
    Query.SQL.Add('     (tb_cupom_fiscal_item.cfii_sequencial = :cfii_sequencial)                                                                               ');
    Query.SQL.Add('   and                                                                                                                                       ');
    Query.SQL.Add('     (tb_cupom_fiscal_item.cfii_cupom_fiscal = :cfii_id))                                                                                    ');
    Query.ParamByName('cfii_empresa').AsInteger    := TGlobal.GetInstance.EmpId;
    Query.ParamByName('cfii_id').AsInteger         := pId;
    Query.ParamByName('cfii_sequencial').AsInteger := pSequencial;
    Query.ParamByName('pDiferenca').AsCurrency     := pDiferenca;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSintegra.CalcularDescontoAcrescimoRateado;
var
  Query: TFDQuery;
  vId_Cupom, vECF: Integer;
  vTributacao: string;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    //Filtrar cupons do periodo
    Query.SQL.Clear;
    Query.SQL.Add('Select                                                                                        ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_ecf,                                                                  ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_dt_emissao,                                                           ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_id                                                                    ');
    Query.SQL.Add('from tb_cupom_fiscal                                                                          ');
    Query.SQL.Add('where                                                                                         ');
    Query.SQL.Add('    (                                                                                         ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_empresa = :cfi_empresa)                                           ');
    Query.SQL.Add('     and                                                                                      ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and :data_final)                 ');
    Query.SQL.Add('     and                                                                                      ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                ');
    Query.SQL.Add('     and                                                                                      ');
    Query.SQL.Add('       (tb_cupom_fiscal.cfi_desconto_total > 0)                                               ');
    Query.SQL.Add('    )                                                                                         ');
    Query.SQL.Add('order by tb_cupom_fiscal.cfi_ecf, tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal.cfi_id      ');
    Query.ParamByName('cfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data_inicial').AsDate := dbedtSIN_DT_INICIO.Date;
    Query.ParamByName('data_final').AsDate := dbedtSIN_DT_FIM.Date;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        AcharPorcentagemDescAcre(Query.FieldByName('cfi_id').AsInteger, Query.FieldByName('cfi_ecf').AsInteger);
        Query.Next;
      end;
    end;
    Query.Close;
    // Comitar
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSintegra.CarregarCampos;
begin
  edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMSintegra.fdqryTB_SINTEGRASIN_USUARIO.AsInteger).UsuNome;
  if (DMSintegra.fdqryTB_SINTEGRASIN_CAMINHO_ARQUIVO.AsString <> EmptyStr) then
    edtCaminhoSintegra.Text := TGlobal.GetInstance.EmpCaminhoDocFiscais + DMSintegra.fdqryTB_SINTEGRASIN_CAMINHO_ARQUIVO.AsString;
  mmoArquivo.Lines.Clear;
  if FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + DMSintegra.fdqryTB_SINTEGRASIN_CAMINHO_ARQUIVO.AsString) then
    mmoArquivo.Lines.LoadFromFile(TGlobal.GetInstance.EmpCaminhoDocFiscais + DMSintegra.fdqryTB_SINTEGRASIN_CAMINHO_ARQUIVO.AsString);
end;

procedure TFrmManSintegra.CarregarDadosInventario;
var
  vInventario: TInventario;
begin
  if (dbedtSIN_COD_INVENTARIO.Text = EmptyStr) then
  begin
    dbedtSIN_DATA_INVENTARIO.Clear;
    Exit;
  end;
  vInventario := UClassInventario.RetornaDadosInventario(StrToInt(dbedtSIN_COD_INVENTARIO.Text));
  try
    if (vInventario.PInvId = 0) then
    begin
      dbedtSIN_DATA_INVENTARIO.Clear;
      dbedtSIN_COD_INVENTARIO.Clear;
      dbedtSIN_COD_INVENTARIO.SetFocus;
      raise Exception.Create('Inventário informado não existe.');
    end;
    dbedtSIN_DATA_INVENTARIO.Date := vInventario.PInvData;
  finally
    FreeAndNil(vInventario);
  end;
end;

procedure TFrmManSintegra.CompararReducaoZ_CupomFiscal;
var
  Query, Query1: TFDQuery;
  vValorDiferenca, vValorReducaoZ: Currency;
begin
  Query     := TFDQuery.Create(nil);
  Query1    := TFDQuery.Create(nil);
  try
    Query.Connection   := DMBase.fdconBase;
    Query.Transaction  := DMCupomFiscal.fdtrnsCupomFiscal;
    Query1.Connection  := DMBase.fdconBase;
    Query1.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    //Quebro por ecf, emissão e aliquota para poder comparar com a redução Z
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                                                                                ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_ecf,                                                                                                                                                           ');
    Query.SQL.Add('    tb_cupom_fiscal.cfi_dt_emissao,                                                                                                                                                    ');
    Query.SQL.Add('    tb_cupom_fiscal_item.cfii_tributacao,                                                                                                                                              ');
    Query.SQL.Add('    sum((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) + coalesce(tb_cupom_fiscal_item.cfii_acrescimo_rateado, 0)) as total_cupom   ');
    Query.SQL.Add(' from tb_cupom_fiscal_item                                                                                                                                                             ');
    Query.SQL.Add('    left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)         ');
    Query.SQL.Add(' where                                                                                                                                                                                 ');
    Query.SQL.Add('    (                                                                                                                                                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                                                              ');
    Query.SQL.Add('     and                                                                                                                                                                               ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_dt_emissao between :data_inicial and :data_final)                                                                                                           ');
    Query.SQL.Add('     and                                                                                                                                                                               ');
    Query.SQL.Add('      (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                                                                                                          ');
    Query.SQL.Add('     and                                                                                                                                                                               ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                                                                    ');
    Query.SQL.Add('    )                                                                                                                                                                                  ');
    Query.SQL.Add(' group by tb_cupom_fiscal.cfi_ecf, tb_cupom_fiscal.cfi_dt_emissao, tb_cupom_fiscal_item.cfii_tributacao                                                                                ');
    Query.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data_inicial').AsDate    := dbedtSIN_DT_INICIO.Date;
    Query.ParamByName('data_final').AsDate    := dbedtSIN_DT_FIM.Date;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      Query.First;
      while not(Query.Eof) do
      begin
        vValorDiferenca := 0;
        vValorReducaoZ  := 0;
        vValorReducaoZ  := PegaValorReducaoZ(Query.FieldByName('cfi_dt_emissao').AsDateTime, Query.FieldByName('cfi_ecf').AsInteger, Query.FieldByName('cfii_tributacao').AsString);
        if (vValorReducaoZ > 0) then
          vValorDiferenca := (Query.FieldByName('total_cupom').AsCurrency - vValorReducaoZ);
        if  vValorDiferenca > 0 then
        begin
          Query1.Close;
          Query1.SQL.Clear;
          Query1.SQL.Add(' select first 1                                                                                                                                                                         ');
          Query1.SQL.Add('  tb_cupom_fiscal.cfi_ecf,                                                                                                                                                              ');
          Query1.SQL.Add('  tb_cupom_fiscal.cfi_id,                                                                                                                                                              ');
          Query1.SQL.Add('  tb_cupom_fiscal.cfi_dt_emissao,                                                                                                                                                       ');
          Query1.SQL.Add('  tb_cupom_fiscal_item.cfii_cupom_fiscal,                                                                                                                                               ');
          Query1.SQL.Add('  tb_cupom_fiscal_item.cfii_sequencial,                                                                                                                                                 ');
          Query1.SQL.Add('  tb_cupom_fiscal_item.cfii_valor_total,                                                                                                                                                ');
          Query1.SQL.Add('  tb_cupom_fiscal_item.cfii_desconto_rateado,                                                                                                                                           ');
          Query1.SQL.Add('  tb_cupom_fiscal_item.cfii_tributacao                                                                                                                                                  ');
          Query1.SQL.Add(' from tb_cupom_fiscal_item                                                                                                                                                              ');
          Query1.SQL.Add('   left outer join tb_cupom_fiscal on (tb_cupom_fiscal_item.cfii_empresa = tb_cupom_fiscal.cfi_empresa) and (tb_cupom_fiscal_item.cfii_cupom_fiscal = tb_cupom_fiscal.cfi_id)           ');
          Query1.SQL.Add(' where                                                                                                                                                                                  ');
          Query1.SQL.Add('   (                                                                                                                                                                                    ');
          Query1.SQL.Add('     (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa)                                                                                                                                ');
          Query1.SQL.Add('    and                                                                                                                                                                                 ');
          Query1.SQL.Add('     (tb_cupom_fiscal.cfi_dt_emissao = :data_venda)                                                                                                                                     ');
          Query1.SQL.Add('    and                                                                                                                                                                                 ');
          Query1.SQL.Add('     (tb_cupom_fiscal.cfi_ecf = :cfii_ecf)                                                                                                                                              ');
          Query1.SQL.Add('    and                                                                                                                                                                                 ');
          Query1.SQL.Add('     (tb_cupom_fiscal.cfi_situacao <> ''C'')                                                                                                                                            ');
          Query1.SQL.Add('    and                                                                                                                                                                                 ');
          Query1.SQL.Add('     (tb_cupom_fiscal_item.cfii_situacao <> ''C'')                                                                                                                                      ');
          Query1.SQL.Add('    and                                                                                                                                                                                 ');
          Query1.SQL.Add('     (tb_cupom_fiscal_item.cfii_tributacao = :cfi_tributacao)                                                                                                                           ');
          Query1.SQL.Add('   )                                                                                                                                                                                    ');
          Query1.SQL.Add(' order by tb_cupom_fiscal_item.cfii_valor_total desc                                                                                                                                    ');
          Query1.ParamByName('cfii_empresa').AsInteger  := TGlobal.GetInstance.EmpId;
          Query1.ParamByName('data_venda').AsDate       := Query.FieldByName('cfi_dt_emissao').AsDateTime;
          Query1.ParamByName('cfii_ecf').AsInteger      := Query.FieldByName('cfi_ecf').AsInteger;
          Query1.ParamByName('cfi_tributacao').AsString := Query.FieldByName('cfii_tributacao').AsString;
          Query1.Open;
          if (Query1.RecordCount > 0) then
          begin
            CalculaDiferencaReducaoZ(Query1.FieldByName('cfi_id').AsInteger, Query1.FieldByName('cfii_sequencial').AsInteger , vValorDiferenca);
          end;
          Query1.Close;
        end;
        Query.Next;
      end;
    end;
    Query.Close;
    // Comitar
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSintegra.CorrigirCOOVazio();
var
  Query: TFDQuery;
begin
  Query     := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;

    //Arrumo os COO Inicial vazios
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' Update tb_ecf_reducao_z                                                          ');
    Query.SQL.Add('     set tb_ecf_reducao_z.rdz_coo_inicial = tb_ecf_reducao_z.rdz_coo              ');
    Query.SQL.Add(' where                                                                            ');
    Query.SQL.Add('    (                                                                             ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)                               ');
    Query.SQL.Add('     and                                                                          ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_data_movimento between :data_inicial and :data_final) ');
    Query.SQL.Add('     and                                                                          ');
    Query.SQL.Add('      ((tb_ecf_reducao_z.rdz_coo_inicial = '''')                                  ');
    Query.SQL.Add('     or                                                                           ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_coo_inicial is null))                                 ');
    Query.SQL.Add('    )                                                                             ');
    Query.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data_inicial').AsDate := DMSintegra.fdqryTB_SINTEGRASIN_DT_INICIO.AsDateTime;
    Query.ParamByName('data_final').AsDate := DMSintegra.fdqryTB_SINTEGRASIN_DT_FIM.AsDateTime;
    Query.ExecSQL;
    Query.Close;

    //Arrumo os COO Final vazios
    Query.SQL.Clear;
    Query.SQL.Add(' Update tb_ecf_reducao_z                                                          ');
    Query.SQL.Add('     set tb_ecf_reducao_z.rdz_coo_final = tb_ecf_reducao_z.rdz_coo                ');
    Query.SQL.Add(' where                                                                            ');
    Query.SQL.Add('    (                                                                             ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_empresa = :rdz_empresa)                               ');
    Query.SQL.Add('     and                                                                          ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_data_movimento between :data_inicial and :data_final) ');
    Query.SQL.Add('     and                                                                          ');
    Query.SQL.Add('      ((tb_ecf_reducao_z.rdz_coo_final = '''')                                    ');
    Query.SQL.Add('     or                                                                           ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_coo_final is null))                                   ');
    Query.SQL.Add('    )                                                                             ');
    Query.ParamByName('rdz_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data_inicial').AsDate := DMSintegra.fdqryTB_SINTEGRASIN_DT_INICIO.AsDateTime;
    Query.ParamByName('data_final').AsDate := DMSintegra.fdqryTB_SINTEGRASIN_DT_FIM.AsDateTime;
    Query.ExecSQL;
    Query.Close;

    // Comitar
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSintegra.CorrigirDadosSintegra;
begin
  try
   // CorrigirValorICMSCupomItem;
   // CalcularDescontoAcrescimoRateado;
   // CompararReducaoZ_CupomFiscal;
    CorrigirCOOVazio;
  except
    raise Exception.Create('Erro ao corrigir os dados.');
  end;
end;

procedure TFrmManSintegra.CorrigirValorICMSCupomItem;
var
  Query: TFDQuery;
  vPercDesc, vPercAcre: Currency;
  vId_Cupom: Integer;
begin
  Query     := TFDQuery.Create(nil);
  vPercDesc := 0;
  vPercAcre := 0;
  vId_Cupom := 0;
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    //Informo as Aliquotas de Icms que estão zeradas e são tributadas
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_cupom_fiscal_item                              ');
    Query.SQL.Add('      SET tb_cupom_fiscal_item.cfii_aliquota = tb_cupom_fiscal_item.cfii_tributacao ');
    Query.SQL.Add('  where                                                   ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa) ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_aliquota = 0)            ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      ((tb_cupom_fiscal_item.cfii_tributacao <> ''F'')    ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_tributacao <> ''I'')     ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_tributacao <> ''N''))    ');
    Query.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSintegra.dbcbbSIN_MESExit(Sender: TObject);
begin
  inherited;
  PreencherData;
end;

procedure TFrmManSintegra.dbedtSIN_COD_INVENTARIOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMSintegra.fdqryPESQUISA_INVENTARIO, 560, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Invetários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMSintegra.fdqryTB_SINTEGRASIN_COD_INVENTARIO.AsInteger := DMSintegra.fdqryPESQUISA_INVENTARIOINV_ID.AsInteger;
      DMSintegra.fdqryTB_SINTEGRASIN_DATA_INVENTARIO.AsDateTime := DMSintegra.fdqryPESQUISA_INVENTARIOINV_DATA.AsDateTime;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManSintegra.dbedtSIN_COD_INVENTARIOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosInventario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSintegra.dbedtSIN_ANOExit(Sender: TObject);
begin
  inherited;
  PreencherData;
end;

procedure TFrmManSintegra.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) then
    btnGerarSintegraClick(Sender);
end;

procedure TFrmManSintegra.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSintegra.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbcbbSIN_MES.SetFocus;
      dbedtSIN_DATA_INVENTARIO.Enabled := False;
    end;
    CarregarCampos;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSintegra.fdqryTB_SINTEGRA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManSintegra.PegaValorReducaoZ(pMovimento: TDate; pECF: Integer;
  pTributacao: string): Currency;
var
  Query: TFDQuery;
  vTributacao: string;
begin
  Query     := TFDQuery.Create(nil);
  try
    if (pTributacao = 'F') then vTributacao := 'FF';
    if (pTributacao = 'I') then vTributacao := 'II';
    if (pTributacao = 'N') then vTributacao := 'NN';
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    //Informo as Aliquotas de Icms que estão zeradas e são tributadas
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                                                                                                                                    ');
    Query.SQL.Add('     tb_ecf_reducao_z_item.rdzi_total                                                                                                                                      ');
    Query.SQL.Add(' from tb_ecf_reducao_z_item                                                                                                                                                ');
    Query.SQL.Add('    left outer join tb_ecf_reducao_z on (tb_ecf_reducao_z_item.rdzi_empresa = tb_ecf_reducao_z.rdz_empresa) and (tb_ecf_reducao_z_item.rdzi_red = tb_ecf_reducao_z.rdz_id) ');
    Query.SQL.Add(' where                                                                                                                                                                     ');
    Query.SQL.Add('    (                                                                                                                                                                      ');
    Query.SQL.Add('      (tb_ecf_reducao_z_item.rdzi_empresa = :rdzi_empresa)                                                                                                                 ');
    Query.SQL.Add('     and                                                                                                                                                                   ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_data_movimento = :data_movimento)                                                                                                              ');
    Query.SQL.Add('     and                                                                                                                                                                   ');
    Query.SQL.Add('      (tb_ecf_reducao_z.rdz_ecf = :rdzi_ecf)                                                                                                                               ');
    if (pTributacao <> 'F') and (pTributacao <> 'I') and (pTributacao <> 'N')  then
    begin
      Query.SQL.Add('     and                                                                                                                                                                 ');
      Query.SQL.Add('       (tb_ecf_reducao_z_item.rdzi_aliquota = :rdzi_aliquota)                                                                                                            ');
      Query.ParamByName('rdzi_aliquota').AsCurrency := StrToCurr(StringReplace(pTributacao, '.',',', [rfReplaceAll, rfIgnoreCase]));
    end
    else
    begin
      Query.SQL.Add('     and                                                                                                                                                                 ');
      Query.SQL.Add('       (tb_ecf_reducao_z_item.rdzi_indice = :rdzi_indice)                                                                                                                ');
      Query.ParamByName('rdzi_indice').AsString := vTributacao;
    end;
    Query.SQL.Add('    )                                                                                                                                                                      ');
    Query.ParamByName('rdzi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('data_movimento').AsDate  := pMovimento;
    Query.ParamByName('rdzi_ecf').AsInteger     := pECF;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := Query.FieldByName('rdzi_total').AsCurrency
    else
      Result := 0;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSintegra.PreencherData;
var
  vDataAtual: TDate;
  vMes, vAno: string;
begin
  try
    vMes := IntToStr(dbcbbSIN_MES.ItemIndex + 1);
    if (dbedtSIN_ANO.Text = EmptyStr) then
      vAno := IntToStr(YearOf(getNow))
    else
      vAno := dbedtSIN_ANO.Text;
    vDataAtual := StrToDate('01/' + TGlobal.GetInstance.PreencherEspacoEsquerda(vMes, '0', 2) + '/' + vAno);
    dbedtSIN_DT_INICIO.Date := StartOfTheMonth(vDataAtual);
    dbedtSIN_DT_FIM.Date    := EndOfTheMonth(vDataAtual);
  except
    //Silencioso
  end;
end;

procedure TFrmManSintegra.RecalcualarValorICMS;
var
  Query: TFDQuery;
begin
  Query     := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMCupomFiscal.fdtrnsCupomFiscal;
    //Informo as Aliquotas de Icms que estão zeradas e são tributadas
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' UPDATE tb_cupom_fiscal_item                              ');
    Query.SQL.Add('      SET tb_cupom_fiscal_item.cfii_icms_valor = Round((((tb_cupom_fiscal_item.cfii_valor_total - coalesce(tb_cupom_fiscal_item.cfii_desconto_rateado, 0)) * tb_cupom_fiscal_item.cfii_aliquota) / 100) - 0.005, 2) ');
    Query.SQL.Add('  where                                                   ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_empresa = :cfii_empresa) ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_aliquota = 0)            ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      ((tb_cupom_fiscal_item.cfii_tributacao <> ''F'')    ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_tributacao <> ''I'')     ');
    Query.SQL.Add('     and                                                  ');
    Query.SQL.Add('      (tb_cupom_fiscal_item.cfii_tributacao <> ''N''))    ');
    Query.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
    Query.Close;
    // Comitar
    if (DMCupomFiscal.fdtrnsCupomFiscal.Active) then
      DMCupomFiscal.fdtrnsCupomFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

end.
