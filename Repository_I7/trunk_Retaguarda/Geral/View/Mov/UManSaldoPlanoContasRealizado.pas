unit UManSaldoPlanoContasRealizado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxTL, cxMaskEdit, cxImageComboBox, cxTLdxBarBuiltInMenu,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxContainer, cxEdit, cxCheckBox, Vcl.Mask, JvExMask,
  JvToolEdit, cxTextEdit, cxInplaceContainer, cxDBTL, cxTLData,
  DB, dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, UDMMovContaRealizado, UClassGlobal,
  UClassMovContaRealizado, System.StrUtils, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxScrollbarAnnotations, dxDateRanges,
  cxButtons;

type
  TFrmManSaldoPlanoContasRealizado = class(TFrmManPadrao)
    pnlPesquisaPlanoContas: TPanel;
    rgFiltrarLocalizar: TRadioGroup;
    grpPesquisa: TGroupBox;
    edtFiltro: TcxTextEdit;
    GroupBox16: TGroupBox;
    Label23: TLabel;
    Label25: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    btnImprimir: TBitBtn;
    pgcSaldoRealizado: TPageControl;
    tsSintetico: TTabSheet;
    tsAnalitico: TTabSheet;
    pnlSintetico: TPanel;
    cxDBTreeList1: TcxDBTreeList;
    cxDBTreeList1CONTA_ID: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_CODIGO: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_DESC: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_TIPO: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_VALOR: TcxDBTreeListColumn;
    pnlAnalitico: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1MOVR_MOVIMENTO_CONTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_SEQUENCIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_DOC_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_DOC_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COD_DOC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COD_PESSOA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1AGRUPAR: TcxGridDBColumn;
    GroupBox1: TGroupBox;
    chkReceita: TcxCheckBox;
    chkDespesas: TcxCheckBox;
    chkMostrarZerados: TcxCheckBox;
    cxgrdCadastroDBTableView1MOVR_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR: TcxGridDBColumn;
    chkMovBanc: TcxCheckBox;
    cxgrdCadastroDBTableView1DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MCR_SISTEMA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOVR_DT_EMISSAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure chkMostrarZeradosPropertiesEditValueChanged(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure pgcSaldoRealizadoChange(Sender: TObject);
    procedure chkDespesasPropertiesEditValueChanged(Sender: TObject);
    procedure chkReceitaPropertiesEditValueChanged(Sender: TObject);
    procedure ImprimirSaldoContas();
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TcxGridTableControllerAccess = class (TcxGridTableController);
var
  FrmManSaldoPlanoContasRealizado: TFrmManSaldoPlanoContasRealizado;

implementation

uses
  UManImprimirSaldoRealizado;

{$R *.dfm}

procedure TFrmManSaldoPlanoContasRealizado.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManSaldoPlanoContasRealizado.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  pnlDados.Enabled := False;
  try
    Application.ProcessMessages;
    UClassMovContaRealizado.AbrirQuerySaldoPlanoContasRealizado(edtDataInicial.Date, edtDataFinal.Date);
    cxDBTreeList1.FullExpand;
    chkMostrarZeradosPropertiesEditValueChanged(Sender);
    pgcSaldoRealizadoChange(Sender);
  finally
    pnlDados.Enabled := True;
  end;
end;

procedure TFrmManSaldoPlanoContasRealizado.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    if (pgcSaldoRealizado.ActivePage = tsSintetico) then
    begin
      if (DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.RecordCount > 0) then
      begin
        UClassMovContaRealizado.ImprimirSaldoPlanoContasRealizado(edtDataInicial.Date, edtDataFinal.Date);
      end
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    end
    else
      ImprimirSaldoContas;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManSaldoPlanoContasRealizado.chkDespesasPropertiesEditValueChanged(
  Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  chkMovBanc.Enabled := chkDespesas.Checked = True;
  if (pgcSaldoRealizado.ActivePage = tsSintetico) then
  begin
    case rgFiltrarLocalizar.ItemIndex of
      0: vTipo := 'FILTRAR';
      1: vTipo := 'LOCALIZAR';
    end;
    UClassMovContaRealizado.FiltrarSaldoPlanoContasRealizado(chkMostrarZerados.Checked, chkReceita.Checked, chkDespesas.Checked, vTipo, edtFiltro.Text);
    cxDBTreeList1.FullExpand;
  end
  else
  if (pgcSaldoRealizado.ActivePage = tsAnalitico) then
    UClassMovContaRealizado.FiltrarMovimentos(chkReceita.Checked, chkDespesas.Checked, chkMovBanc.Checked);
end;

procedure TFrmManSaldoPlanoContasRealizado.chkMostrarZeradosPropertiesEditValueChanged(
  Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  if (pgcSaldoRealizado.ActivePage = tsSintetico) then
  begin
    case rgFiltrarLocalizar.ItemIndex of
      0: vTipo := 'FILTRAR';
      1: vTipo := 'LOCALIZAR';
    end;
    UClassMovContaRealizado.FiltrarSaldoPlanoContasRealizado(chkMostrarZerados.Checked, chkReceita.Checked, chkDespesas.Checked, vTipo, edtFiltro.Text);
    cxDBTreeList1.FullExpand;
  end
end;

procedure TFrmManSaldoPlanoContasRealizado.chkReceitaPropertiesEditValueChanged(
  Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  if (pgcSaldoRealizado.ActivePage = tsSintetico) then
  begin
    case rgFiltrarLocalizar.ItemIndex of
      0: vTipo := 'FILTRAR';
      1: vTipo := 'LOCALIZAR';
    end;
    UClassMovContaRealizado.FiltrarSaldoPlanoContasRealizado(chkMostrarZerados.Checked, chkReceita.Checked, chkDespesas.Checked, vTipo, edtFiltro.Text);
    cxDBTreeList1.FullExpand;
  end
  else
  if (pgcSaldoRealizado.ActivePage = tsAnalitico) then
    UClassMovContaRealizado.FiltrarMovimentos(chkReceita.Checked, chkDespesas.Checked, chkMovBanc.Checked);
end;

procedure TFrmManSaldoPlanoContasRealizado.edtFiltroPropertiesChange(
  Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  if (pgcSaldoRealizado.ActivePage = tsSintetico) then
  begin
    case rgFiltrarLocalizar.ItemIndex of
      0: vTipo := 'FILTRAR';
      1: vTipo := 'LOCALIZAR';
    end;
    UClassMovContaRealizado.FiltrarSaldoPlanoContasRealizado(chkMostrarZerados.Checked, chkReceita.Checked, chkDespesas.Checked, vTipo, edtFiltro.Text);
    cxDBTreeList1.FullExpand;
  end
  else
  if (pgcSaldoRealizado.ActivePage = tsAnalitico) then
  begin
    //TcxGridTableControllerAccess(cxgrdCadastroDBTableView1.Controller).ApplyFindFilterText(edtFiltro.Text);
    cxgrdCadastroDBTableView1.DataController.FindCriteria.text := (edtFiltro.Text);

  end;
end;

procedure TFrmManSaldoPlanoContasRealizado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassMovContaRealizado.FecharQuerySaldoPlanoContasRealizado();
end;

procedure TFrmManSaldoPlanoContasRealizado.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
  begin
    btnFiltrarClick(Sender);
    Key := 0;
    Exit;
  end
  else
  if (Key = VK_F5) and (DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Active) then
    DMMovContaRealizado.fdqrySALDO_PLANO_CONTAS_REALIZADO.Refresh
  else
  if (Key = VK_F8) then
    btnImprimirClick(Sender);
end;

procedure TFrmManSaldoPlanoContasRealizado.FormShow(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  btnConfirmar.Visible := False;
  btnCancelar.Visible := False;
  btnFechar.Visible := True;
  pgcSaldoRealizado.ActivePage := tsSintetico;
  chkMovBanc.Enabled := False;
  edtDataInicial.SetFocus;
end;

procedure TFrmManSaldoPlanoContasRealizado.ImprimirSaldoContas;
begin
  try
    ParametroAbertura.pData01 := edtDataInicial.Date;
    ParametroAbertura.pData02 := edtDataFinal.Date;
    frmManImprimirSaldoRealizado := TfrmManImprimirSaldoRealizado.Create(Self, '', ParametroAbertura);
    frmManImprimirSaldoRealizado.ShowModal;
  finally
    frmManImprimirSaldoRealizado.Release;
  end;
end;

procedure TFrmManSaldoPlanoContasRealizado.pgcSaldoRealizadoChange(
  Sender: TObject);
begin
  inherited;
  if (pgcSaldoRealizado.ActivePage = tsAnalitico) then
  begin
    if (chkDespesas.Checked = True) then
      chkMovBanc.Enabled := True
    else
      chkMovBanc.Enabled := False;
    UClassMovContaRealizado.AbrirListaMovContaRealizado(edtDataInicial.Date, edtDataFinal.Date);
    UClassMovContaRealizado.FiltrarMovimentos(chkReceita.Checked, chkDespesas.Checked, chkMovBanc.Checked);
  end
  else
    chkMovBanc.Enabled := False;
end;

end.
