unit UManSaldoPlanoContas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCustomData,
  cxStyles, cxTL, cxMaskEdit, cxImageComboBox, cxTLdxBarBuiltInMenu,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxInplaceContainer, cxDBTL,
  cxTLData, cxTextEdit, Vcl.ExtCtrls, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, db, cxCheckBox, cxProgressBar,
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
  dxSkinXmas2008Blue;

type
  TFrmManSaldoPlanoContas = class(TFrmManPadrao)
    pnlPlanoContas: TPanel;
    pnlPesquisaPlanoContas: TPanel;
    rgFiltrarLocalizar: TRadioGroup;
    grpPesquisa: TGroupBox;
    edtFiltro: TcxTextEdit;
    cxDBTreeList1: TcxDBTreeList;
    cxDBTreeList1CONTA_CODIGO: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_DESC: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_ID: TcxDBTreeListColumn;
    cxDBTreeList1CONTA_TIPO: TcxDBTreeListColumn;
    cxDBTreeList1SALDO_ANT: TcxDBTreeListColumn;
    cxDBTreeList1DEBITO: TcxDBTreeListColumn;
    cxDBTreeList1CREDITO: TcxDBTreeListColumn;
    cxDBTreeList1SALDO_PERIODO: TcxDBTreeListColumn;
    GroupBox16: TGroupBox;
    Label23: TLabel;
    Label25: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    btnImprimir: TBitBtn;
    chkMostrarZerados: TcxCheckBox;
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtFiltroPropertiesChange(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure cxDBTreeList1DblClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure chkMostrarZeradosPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManSaldoPlanoContas: TFrmManSaldoPlanoContas;

implementation

{$R *.dfm}

uses UDMPlanoContas, UClassPlanoContas, UClassGlobal, UManContaExtrato,
  UClassMovimentoConta;

procedure TFrmManSaldoPlanoContas.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManSaldoPlanoContas.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  pnlDados.Enabled := False;
  try
    Application.ProcessMessages;
    UClassPlanoContas.AbrirQuerySaldoPlanoContas(edtDataInicial.Date, edtDataFinal.Date);
    cxDBTreeList1.FullExpand;
    chkMostrarZeradosPropertiesEditValueChanged(Sender);
  finally
    pnlDados.Enabled := True;
  end;
end;

procedure TFrmManSaldoPlanoContas.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    if (DmPlanoContas.fdqrySALDO_PLANO_CONTAS.RecordCount > 0) then
    begin
      UClassPlanoContas.ImprimirSaldoPlanoContas(edtDataInicial.Date, edtDataFinal.Date);
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmManSaldoPlanoContas.chkMostrarZeradosPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (chkMostrarZerados.Checked) then
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Filtered := False
  else
  begin
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Filter := '((saldo_ant > 0) or (debito > 0) or (credito > 0) or (saldo_periodo > 0))';
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Filtered := True;
  end;
end;

procedure TFrmManSaldoPlanoContas.cxDBTreeList1DblClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  try
    vAbertura.pInteger01 := DmPlanoContas.fdqrySALDO_PLANO_CONTASCONTA_ID.AsInteger;
    vAbertura.pData01 := edtDataInicial.Date;
    vAbertura.pData02 := edtDataFinal.Date;
    FrmManContaExtrato := TFrmManContaExtrato.Create(Self, EmptyStr, vAbertura);
    FrmManContaExtrato.ShowModal;
  finally
    FrmManContaExtrato.Release;
  end;
end;

procedure TFrmManSaldoPlanoContas.edtFiltroPropertiesChange(Sender: TObject);
begin
  inherited;
  if not(DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Active) then
    Exit;
  // Filtrar ou Localizar
  if (rgFiltrarLocalizar.ItemIndex = 1) then
  begin
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Filtered := False;
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Locate('conta_desc', edtFiltro.Text, [loPartialKey])
  end
  else
  begin
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.FilterOptions := [foCaseInsensitive];
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Filter := 'conta_desc like ' + QuotedStr('%' + edtFiltro.Text + '%');
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Filtered := True;
  end;
  cxDBTreeList1.FullExpand;
end;

procedure TFrmManSaldoPlanoContas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPlanoContas.FecharQuerySaldoPlanoContas();
end;

procedure TFrmManSaldoPlanoContas.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F5) and (DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Active) then
    DmPlanoContas.fdqrySALDO_PLANO_CONTAS.Refresh;
end;

procedure TFrmManSaldoPlanoContas.FormShow(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  btnConfirmar.Visible := False;
  btnCancelar.Visible := False;
  btnFechar.Visible := True;
end;

end.
