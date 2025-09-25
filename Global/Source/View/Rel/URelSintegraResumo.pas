unit URelSintegraResumo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, system.DateUtils, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmRelSintegraResumo = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpFiltro: TGroupBox;
    cbbFiltro: TJvComboBox;
    grpCFOP: TGroupBox;
    pnl3: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    edtCFOP: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelSintegraResumo: TfrmRelSintegraResumo;
  vFiltro, vCFOP, vDesFiltro: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UDMSintegra, UClassSintegra;

procedure TfrmRelSintegraResumo.btnConfirmarClick(Sender: TObject);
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
      UClassSintegra.AbrirQueryRelSintegra(vFiltro, vCFOP, vDataInicial, vDataFinal);
      if ((DMSintegra.fdqryREL_SINTEGRA_NF.RecordCount > 0) OR (DMSintegra.fdqryREL_SINTEGRA_CFOP.RecordCount > 0)) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      UClassSintegra.FecharQueryRelSintegra;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelSintegraResumo.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
//  edtDataInicial.Date := StartOfTheMonth(getNow);
//  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbFiltro.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelSintegraResumo.GerarRelatorio;
begin
  try
    DMSintegra.frxrprtREL_SINTEGRA.variables['vTituloRelatorio'] := QuotedStr('Listagem Sintegra');
    DMSintegra.frxrprtREL_SINTEGRA.variables['vDescFiltros']     := QuotedStr(vDesFiltro);
    DMSintegra.frxrprtREL_SINTEGRA.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMSintegra.frxrprtREL_SINTEGRA.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
    DMSintegra.frxrprtREL_SINTEGRA.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                    '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                    '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
    DMSintegra.frxrprtREL_SINTEGRA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelSintegraResumo.PreencherFiltros;
begin
  vCFOP        := EmptyStr;
  vFiltro      := EmptyStr;
  vDataInicial := 0;
  vDataFinal   := 0;

  case cbbFiltro.ItemIndex of
    0 : vFiltro := 'R';
    1 : vFiltro := 'E';
    2 : vFiltro := 'C';
    3 : vFiltro := 'V';
    4 : vFiltro := 'N';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vDesFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vDesFiltro := vDesFiltro + ' \ Tipo: ' + cbbFiltro.Text;

  if Trim(edtCFOP.Text) <> EmptyStr then
  begin
    vCFOP := edtCFOP.Text;
    vDesFiltro := vDesFiltro + ' \ CFOP: ' + edtCFOP.Text;
  end;
end;

end.
