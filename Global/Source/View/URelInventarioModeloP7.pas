unit URelInventarioModeloP7;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxMaskEdit, cxDropDownEdit, cxCalc,
  dxCore, cxDateUtils, cxCalendar, UClassGlobal, JvExStdCtrls, JvCombobox,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelInventarioModeloP7 = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpFolha: TGroupBox;
    grpInventario: TGroupBox;
    edtCodInventario: TJvComboEdit;
    edtFolha: TcxCalcEdit;
    edtDtInventario: TcxDateEdit;
    grpLivro: TGroupBox;
    edtLivro: TcxCalcEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    chkZerados: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure edtCodInventarioButtonClick(Sender: TObject);
    procedure edtCodInventarioExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosInventario();
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelInventarioModeloP7: TfrmRelInventarioModeloP7;

implementation

uses
  UntPesquisar, UDMInventario, UClassInventario;

{$R *.dfm}

procedure TfrmRelInventarioModeloP7.btnConfirmarClick(Sender: TObject);
var
  vZerados: string;
begin
  inherited;
  try
    try
      if (edtCodInventario.Text = EmptyStr) then
      begin
        edtCodInventario.SetFocus;
        raise Exception.Create('Inventário não informado - VERIFIQUE!!!');
      end;
      if (edtLivro.Value = 0) then
      begin
        edtLivro.SetFocus;
        raise Exception.Create('Número do Livro não informado - VERIFIQUE!!!');
      end;
      if (edtFolha.Value = 0) then
      begin
        edtFolha.SetFocus;
        raise Exception.Create('Número da Folha não informado - VERIFIQUE!!!');
      end;

      if (chkZerados.Checked = True) then
        vZerados := 'S'
      else
        vZerados := 'N';

      UClassInventario.AbrirQueryLivroRegistro(StrToInt(edtCodInventario.Text),
                                               vZerados);

      if (DMInventario.fdqryLIVRO_INVENTARIO.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      UClassInventario.FecharQueryLivroRegistro;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelInventarioModeloP7.CarregarDadosInventario;
var
  vInventario: TInventario;
begin
  if (edtCodInventario.Text = EmptyStr) then
  begin
    edtDtInventario.Date := 0;
    Exit;
  end;
  vInventario := UClassInventario.RetornaDadosInventario(StrToInt(edtCodInventario.Text));
  try
    if (vInventario.PInvId = 0) then
    begin
      edtDtInventario.Date := 0;
      edtCodInventario.Clear;
      edtCodInventario.SetFocus;
      raise Exception.Create('Inventário informado não existe.');
    end;
    edtDtInventario.Date := vInventario.PInvData;
  finally
    FreeAndNil(vInventario);
  end;
end;

procedure TfrmRelInventarioModeloP7.edtCodInventarioButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMInventario.fdqryLISTA_INVENTARIO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Inventários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodInventario.Text := DMInventario.fdqryLISTA_INVENTARIOINV_ID.AsString;
      CarregarDadosInventario;
      edtCodInventario.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelInventarioModeloP7.edtCodInventarioExit(Sender: TObject);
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

procedure TfrmRelInventarioModeloP7.FormShow(Sender: TObject);
begin
  inherited;
  try
    tsConfRDPrint.TabVisible := False;
    edtLivro.SetFocus;
    CarregarDadosInventario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelInventarioModeloP7.GerarRelatorio;
begin
  try
    if (cbbTipo.ItemIndex = 0) then
    begin
      DMInventario.frxLIVRO_REGISTRO.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
      DMInventario.frxLIVRO_REGISTRO.variables['vIE']          := QuotedStr(TGlobal.GetInstance.EmpIe);
      DMInventario.frxLIVRO_REGISTRO.variables['vCNPJ']        := QuotedStr(TGlobal.GetInstance.EmpCnpj);
      DMInventario.frxLIVRO_REGISTRO.variables['vFolha']       := QuotedStr(edtFolha.Text);
      DMInventario.frxLIVRO_REGISTRO.variables['vLivro']       := QuotedStr(edtLivro.Text);
      DMInventario.frxLIVRO_REGISTRO.variables['vData']        := QuotedStr(edtDtInventario.Text);
      DMInventario.frxLIVRO_REGISTRO.ShowReport();
    end
    else
    begin
      DMInventario.frxLIVRO_REGISTRO_RET.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
      DMInventario.frxLIVRO_REGISTRO_RET.variables['vIE']          := QuotedStr(TGlobal.GetInstance.EmpIe);
      DMInventario.frxLIVRO_REGISTRO_RET.variables['vCNPJ']        := QuotedStr(TGlobal.GetInstance.EmpCnpj);
      DMInventario.frxLIVRO_REGISTRO_RET.variables['vFolha']       := QuotedStr(edtFolha.Text);
      DMInventario.frxLIVRO_REGISTRO_RET.variables['vLivro']       := QuotedStr(edtLivro.Text);
      DMInventario.frxLIVRO_REGISTRO_RET.variables['vData']        := QuotedStr(edtDtInventario.Text);
      DMInventario.frxLIVRO_REGISTRO_RET.ShowReport();
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

end.
