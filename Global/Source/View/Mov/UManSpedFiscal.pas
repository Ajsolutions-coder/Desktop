unit UManSpedFiscal;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons, System.DateUtils,
  Vcl.ExtCtrls, DB, FireDAC.Comp.Client,
  cxTextEdit, cxDBEdit,
  JvDBCombobox, Vcl.Mask, JvToolEdit,
  JvDBControls, cxMemo, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExStdCtrls, JvCombobox,
  JvExMask, dxGDIPlusClasses, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.DBCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, Winapi.Windows, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  cxCheckBox, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid,
  Vcl.Menus, cxButtons, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations;

type
  TFrmManSpedFiscal = class(TFrmManPadrao)
    Label6: TLabel;
    Label21: TLabel;
    Label16: TLabel;
    Label1: TLabel;
    dbedtSPF_DT_INICIO: TJvDBDateEdit;
    dbcbbSPF_MES: TJvDBComboBox;
    dbedtSPF_ANO: TcxDBTextEdit;
    dbedtSPF_DT_FIM: TJvDBDateEdit;
    Label73: TLabel;
    Label2: TLabel;
    edtCaminhoSpedFiscal: TcxTextEdit;
    dbedtSPF_DT_GERACAO: TJvDBDateEdit;
    grpAquivo: TGroupBox;
    mmoArquivo: TcxMemo;
    grpErro: TGroupBox;
    mmoErro: TcxMemo;
    imgSped: TImage;
    lbl1: TLabel;
    dbcbbSPF_MOTIVO_INVENTARIO: TJvDBComboBox;
    Label77: TLabel;
    dbedtSPF_USUARIO: TcxDBTextEdit;
    Label85: TLabel;
    edtNomeUsuario: TcxTextEdit;
    lblStatus: TLabel;
    lbl2: TLabel;
    dbcbbSPF_FINALIDADE: TJvDBComboBox;
    lbl5: TLabel;
    dbcbbSPF_ATIVIDADE: TJvDBComboBox;
    dbedtSPF_DT_INVENTARIO: TJvDBDateEdit;
    lbl3: TLabel;
    dbedtSPF_COD_INVENTARIO: TJvDBComboEdit;
    lbl4: TLabel;
    grpGerar: TGroupBox;
    chckSPF_GERAR_BLOCO_H: TcxDBCheckBox;
    chckSPF_GERAR_BLOCO_K: TcxDBCheckBox;
    ts1601: TTabSheet;
    pnl1: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    cxgrdbclmnCadastroDBTableView1SFD_SEQUENCIAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SFD_COD_PART_IP: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SFD_COD_PART_IT: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SFD_TOT_VS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SFD_TOT_ISS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1SFD_TOT_OUTROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BCO_NOME_PAGADOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BCO_NOME_INTERMEDIADOR: TcxGridDBColumn;
    btnGerarSpedFiscal: TBitBtn;
    procedure btnGerarSpedFiscalClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbSPF_MESExit(Sender: TObject);
    procedure dbedtSPF_ANOExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtSPF_COD_INVENTARIOButtonClick(Sender: TObject);
    procedure dbedtSPF_COD_INVENTARIOExit(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarCampos;
    procedure CorrigirDadosSped;
    procedure CorrigirValorICMSCupomItem();
    procedure CalcularDescontoAcrescimoRateado();
    procedure AcharPorcentagemDescAcre(pId, pECF: integer);
    procedure AcharTotalAliquotasCupom(pId: integer; pPercDesc, pPercAcre: Currency);
    procedure CompararReducaoZ_CupomFiscal();
    function PegaValorReducaoZ(pMovimento: TDate; pECF: Integer; pTributacao: string): Currency;
    procedure CalculaDiferencaReducaoZ(pID, pSequencial: integer; pDiferenca: Currency);
    procedure RecalcualarValorICMS();
    procedure PreencherData();
    procedure CarregarDadosInventario();

    procedure AbrirFormularioManutencao1601();

  public
    { Public declarations }
  end;

var
  FrmManSpedFiscal: TFrmManSpedFiscal;
  vAcao1601: string;

implementation

{$R *.dfm}

uses UClassGlobal, UClassSpedFiscal, UDMSpedFiscal, UClassUsuario,
  UDMBase, UntPesquisar, UClassInventario, UManSpedFiscal1601;

procedure TFrmManSpedFiscal.AbrirFormularioManutencao1601;
var
  vAbertura1601: TParametro;
  registro: TBookmark;
begin
  if (DMSpedFiscal.fdqryLISTA_1601.RecordCount = 0) and (vAcao1601 <> 'I') then
    Exit;
  try
    vAbertura1601.pInteger01 := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ID.AsInteger;
    vAbertura1601.pInteger02 := DMSpedFiscal.fdqryLISTA_1601SFD_SEQUENCIAL.AsInteger;
    frmManSpedFiscal1601 := TfrmManSpedFiscal1601.Create(Self, vAcao1601, vAbertura1601);
    frmManSpedFiscal1601.ShowModal;
  finally
    frmManSpedFiscal1601.Release;
  end;

  DMSpedFiscal.fdqryLISTA_1601.Refresh();
end;

procedure TFrmManSpedFiscal.AcharPorcentagemDescAcre(pId, pECF: integer);
var
  Query1: TFDQuery;
  vDifDesc: Currency;
  vTributacao: string;
  vSequencial: Integer;
begin
  Query1             := TFDQuery.Create(nil);
  Query1.Connection  := DMBase.fdconBase;
  Query1.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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
  if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
    DMSpedFiscal.fdtrnsSpedFiscal.Commit;
end;

procedure TFrmManSpedFiscal.AcharTotalAliquotasCupom(pId: integer; pPercDesc,
  pPercAcre: Currency);
var
  Query2, Query2_1: TFDQuery;
  vValorDesconto, vDiferenca: Currency;
  vSequenciaItem: integer;
begin
  Query2               := TFDQuery.Create(nil);
  Query2.Connection    := DMBase.fdconBase;
  Query2.Transaction   := DMSpedFiscal.fdtrnsSpedFiscal;
  Query2_1             := TFDQuery.Create(nil);
  Query2_1.Connection  := DMBase.fdconBase;
  Query2_1.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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
      if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
        DMSpedFiscal.fdtrnsSpedFiscal.Commit;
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
        if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
          DMSpedFiscal.fdtrnsSpedFiscal.Commit;
      end;
      Query2.Next;
    end;
  end;
  Query2.Close;
end;

procedure TFrmManSpedFiscal.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');

  if (pSituacao = 'SHOW') then
  begin
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      dbcbbSPF_MES.SetFocus;
      dbedtSPF_DT_INVENTARIO.Enabled := False;
      dbcbbSPF_MOTIVO_INVENTARIO.Enabled := False;
    end;
    CarregarCampos;
    CarregarDadosInventario;
  end;
end;

procedure TFrmManSpedFiscal.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcao1601 := 'A';
  AbrirFormularioManutencao1601;
end;

procedure TFrmManSpedFiscal.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Sped Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSpedFiscal.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSpedFiscal.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E') and (MessageDlg('Deseja excluir Sped Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSpedFiscal.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManSpedFiscal.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcao1601 := 'E';
  AbrirFormularioManutencao1601;
end;

procedure TFrmManSpedFiscal.btnGerarSpedFiscalClick(Sender: TObject);
begin
  inherited;
//  try
    if (dbedtSPF_DT_INICIO.Date > dbedtSPF_DT_FIM.Date) then
    begin
      dbedtSPF_DT_INICIO.SetFocus;
      raise Exception.Create('Data inicial não pode ser maior que a Final - VERIFIQUE');
    end;
    if ((DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger > 0) and
       (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_MOTIVO_INVENTARIO.AsString = EmptyStr))
    then
    begin
      dbcbbSPF_MOTIVO_INVENTARIO.SetFocus;
      raise Exception.Create('Motivo do inventário não informado - VERIFIQUE');
    end;
    try
      DMSpedFiscal.MsgErroSpedFiscal := EmptyStr;

      if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ATUALIZADO.AsString <> 'S') then
        CorrigirDadosSped;

      UClassSpedFiscal.GerarSpedFiscal(dbedtSPF_DT_INICIO.Date,
                                       dbedtSPF_DT_FIM.Date,
                                       dbedtSPF_DT_INVENTARIO.Date,
                                       dbcbbSPF_MES.ItemIndex + 1,
                                       StrToInt(dbedtSPF_ANO.Text),
                                       DMSpedFiscal.fdqryTB_SPED_FISCALSPF_MOTIVO_INVENTARIO.AsString);

      UClassSpedFiscal.AtualizaDadosGeracaoSped;
    finally
      //
    end;

//    MessageDlg('Arquivo "SpedFiscal' + '-' +
//                TGlobal.GetInstance.EmpCnpj +
//                dbedtSPF_ANO.Text +
//                TGlobal.GetInstance.RetornaMesPorExtenso(dbcbbSPF_MES.ItemIndex + 1) +
//                '.txt" Gerado com Sucesso!!!',mtInformation,[mbOk],0);

    MessageDlg('Arquivo "SpedFiscal' +
               '-' +
               TGlobal.GetInstance.EmpCnpj +
               '-' +
               TGlobal.GetInstance.RetornaMesPorExtenso(dbcbbSPF_MES.ItemIndex + 1) +
               '-' +
               dbedtSPF_ANO.Text +
               '.txt" Gerado com Sucesso!!!',mtInformation,[mbOk],0);

    UClassSpedFiscal.MostrarProcessoBloco('');

    CarregarCampos;
end;

procedure TFrmManSpedFiscal.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcao1601 := 'I';
  AbrirFormularioManutencao1601;
end;

procedure TFrmManSpedFiscal.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcao1601 := 'V';
  AbrirFormularioManutencao1601;
end;

procedure TFrmManSpedFiscal.CalculaDiferencaReducaoZ(pID, pSequencial: integer;
  pDiferenca: Currency);
var
  Query: TFDQuery;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSpedFiscal.CalcularDescontoAcrescimoRateado;
var
  Query: TFDQuery;
  vId_Cupom, vECF: Integer;
  vTributacao: string;
begin
  try
    Query             := TFDQuery.Create(nil);
    Query.Connection  := DMBase.fdconBase;
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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
    Query.ParamByName('data_inicial').AsDate := dbedtSPF_DT_INICIO.Date;
    Query.ParamByName('data_final').AsDate := dbedtSPF_DT_FIM.Date;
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
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSpedFiscal.CarregarCampos;
begin
  edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMSpedFiscal.fdqryTB_SPED_FISCALSPF_USUARIO.AsInteger).UsuNome;

  if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_CAMINHO_ARQUIVO.AsString <> EmptyStr) then
    edtCaminhoSpedFiscal.Text := TGlobal.GetInstance.EmpCaminhoDocFiscais + DMSpedFiscal.fdqryTB_SPED_FISCALSPF_CAMINHO_ARQUIVO.AsString;

  mmoArquivo.Lines.Clear;

  if FileExists(TGlobal.GetInstance.EmpCaminhoDocFiscais + DMSpedFiscal.fdqryTB_SPED_FISCALSPF_CAMINHO_ARQUIVO.AsString) then
    mmoArquivo.Lines.LoadFromFile(TGlobal.GetInstance.EmpCaminhoDocFiscais + DMSpedFiscal.fdqryTB_SPED_FISCALSPF_CAMINHO_ARQUIVO.AsString);

  mmoErro.Lines.Add(DMSpedFiscal.MsgErroSpedFiscal);
end;

procedure TFrmManSpedFiscal.CarregarDadosInventario;
var
  vInventario: TInventario;
begin
  if (DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger = 0) then
  begin
    dbedtSPF_DT_INVENTARIO.Clear;
    Exit;
  end;
  vInventario := UClassInventario.RetornaDadosInventario(DMSpedFiscal.fdqryTB_SPED_FISCALSPF_COD_INVENTARIO.AsInteger);
  try
    if (vInventario.PInvId = 0) then
    begin
      dbcbbSPF_MOTIVO_INVENTARIO.Enabled := False;
      dbedtSPF_DT_INVENTARIO.Clear;
      dbedtSPF_COD_INVENTARIO.Clear;
      dbedtSPF_COD_INVENTARIO.SetFocus;
      raise Exception.Create('Inventário informado não existe.');
    end;
    dbcbbSPF_MOTIVO_INVENTARIO.Enabled := True;
    dbedtSPF_DT_INVENTARIO.Date := vInventario.PInvData;
  finally
    FreeAndNil(vInventario);
  end;
end;

procedure TFrmManSpedFiscal.CompararReducaoZ_CupomFiscal;
var
  Query, Query1: TFDQuery;
  vValorDiferenca, vValorReducaoZ: Currency;
begin
  Query     := TFDQuery.Create(nil);
  Query1    := TFDQuery.Create(nil);
  try
    Query.Connection   := DMBase.fdconBase;
    Query.Transaction  := DMSpedFiscal.fdtrnsSpedFiscal;
    Query1.Connection  := DMBase.fdconBase;
    Query1.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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
    Query.ParamByName('data_inicial').AsDate    := dbedtSPF_DT_INICIO.Date;
    Query.ParamByName('data_final').AsDate    := dbedtSPF_DT_FIM.Date;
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
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.Commit;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSpedFiscal.CorrigirDadosSped;
begin
  try
    UClassSpedFiscal.MostrarProcessoBloco('Aguarde. Organizando os dados...');
    CorrigirValorICMSCupomItem;
    CalcularDescontoAcrescimoRateado;
//    CompararReducaoZ_CupomFiscal;
  except
    raise Exception.Create('Erro ao corrigir os dados.');
  end;
end;

procedure TFrmManSpedFiscal.CorrigirValorICMSCupomItem;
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
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TFrmManSpedFiscal.dbcbbSPF_MESExit(Sender: TObject);
begin
  inherited;
  PreencherData;
end;

procedure TFrmManSpedFiscal.dbedtSPF_ANOExit(Sender: TObject);
begin
  inherited;
  PreencherData;
end;

procedure TFrmManSpedFiscal.dbedtSPF_COD_INVENTARIOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMSpedFiscal.fdqryPESQUISA_INVENTARIO, 560, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Invetários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      dbedtSPF_COD_INVENTARIO.Text := DMSpedFiscal.fdqryPESQUISA_INVENTARIOINV_ID.AsString;
      CarregarDadosInventario;
      dbedtSPF_COD_INVENTARIO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManSpedFiscal.dbedtSPF_COD_INVENTARIOExit(Sender: TObject);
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

procedure TFrmManSpedFiscal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) then
    btnGerarSpedFiscalClick(Sender);
end;

procedure TFrmManSpedFiscal.FormShow(Sender: TObject);
begin
  inherited;
  try
    DMSpedFiscal.MsgErroSpedFiscal := EmptyStr;
    UClassSpedFiscal.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManSpedFiscal.PegaValorReducaoZ(pMovimento: TDate; pECF: Integer;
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
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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

procedure TFrmManSpedFiscal.PreencherData;
var
  vDataAtual: TDate;
  vMes, vAno: string;
begin
  try
    vMes := IntToStr(dbcbbSPF_MES.ItemIndex + 1);
    if (dbedtSPF_ANO.Text = EmptyStr) then
      vAno := IntToStr(YearOf(getNow))
    else
      vAno := dbedtSPF_ANO.Text;
    vDataAtual := StrToDate('01/' + TGlobal.GetInstance.PreencherEspacoEsquerda(vMes, '0', 2) + '/' + vAno);
    dbedtSPF_DT_INICIO.Date := StartOfTheMonth(vDataAtual);
    dbedtSPF_DT_FIM.Date    := EndOfTheMonth(vDataAtual);
  except
    //Silencioso
  end;
end;

procedure TFrmManSpedFiscal.RecalcualarValorICMS;
var
  Query: TFDQuery;
begin
  Query     := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMSpedFiscal.fdtrnsSpedFiscal;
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
    if (DMSpedFiscal.fdtrnsSpedFiscal.Active) then
      DMSpedFiscal.fdtrnsSpedFiscal.CommitRetaining;
  finally
    FreeAndNil(Query);
  end;
end;

end.
