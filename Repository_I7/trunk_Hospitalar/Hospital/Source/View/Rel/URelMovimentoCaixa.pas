unit URelMovimentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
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
  dxSkinXmas2008Blue, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmRelMovimentoCaixa = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipoData: TGroupBox;
    cbbTipo: TJvComboBox;
    pnl2: TPanel;
    grpPlano: TGroupBox;
    cbbPlano: TcxLookupComboBox;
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
  frmRelMovimentoCaixa: TfrmRelMovimentoCaixa;
  vTipo, vPlano, vFiltro: string;
  vDataInicial, vDataFinal: TDate;


implementation

uses
  UClassGlobal, UDMMovimentoCaixa, UClassMovimentoCaixa, UDMTabelaPreco, UClassTabelaPreco;

{$R *.dfm}

{ TfrmRelMovimentoCaixa }

procedure TfrmRelMovimentoCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;

      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      UClassMovimentoCaixa.RelatorioMovimentoCaixa(vTipo,
                                                   vPlano,
                                                   vDataInicial,
                                                   vDataFinal);

      GerarRelatorio;
    finally
      DMMovimentoCaixa.fdqryREL_MOV_CAIXA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelMovimentoCaixa.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := getNow;
  edtDataFinal.Date := getNow;

  vTipo   := EmptyStr;

  vDataInicial := 0;
  vDataFinal   := 0;

  edtDataInicial.SetFocus;

  tsConfRDPrint.TabVisible := False;

  // Abrir Query Recebimentos
  UClassTabelaPreco.AbrirQueryPesquisa;
end;

procedure TfrmRelMovimentoCaixa.GerarRelatorio;
begin
  try
    DMMovimentoCaixa.frxREL_MOVIMENTO_CAIXA.variables['vDescFiltros'] := QuotedStr(vFiltro);
    DMMovimentoCaixa.frxREL_MOVIMENTO_CAIXA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelMovimentoCaixa.PreencherFiltros;
begin
  vPlano := EmptyStr;

  case cbbTipo.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'C';
    2 : vTipo := 'D';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  if (cbbPlano.EditValue > 0) then
    vPlano := cbbPlano.EditValue;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if cbbTipo.ItemIndex = 0 then
    vFiltro := vFiltro + ' \ Status: TODOS'
  else
    vFiltro := vFiltro + ' \ Status: ' + cbbTipo.Text;
end;

end.
