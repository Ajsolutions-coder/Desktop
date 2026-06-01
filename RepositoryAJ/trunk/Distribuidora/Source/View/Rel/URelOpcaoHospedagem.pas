unit URelOpcaoHospedagem;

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
  dxSkinXmas2008Blue, cxGroupBox, cxRadioGroup, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI;

type
  TfrmRelOpcaoHospedagem = class(TFrmRelPadrao)
    grpOpcao: TGroupBox;
    rbCompleto: TcxRadioButton;
    rbDiaria: TcxRadioButton;
    rbConsumo: TcxRadioButton;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      vTipoImpressao: string;
  end;

var
  frmRelOpcaoHospedagem: TfrmRelOpcaoHospedagem;
  vOpcao: string;

implementation

uses
  UDMHospedagem, UClassHospedagem, UClassGlobal;

{$R *.dfm}

procedure TfrmRelOpcaoHospedagem.btnConfirmarClick(Sender: TObject);
var
  vImpArquivo: string;
  vDtSaida : TDate;
begin
  inherited;

  vImpArquivo := EmptyStr;
  vImpArquivo := DMHospedagem.fdqryTB_HOSP_CONFIGHSPC_CAMINHO_ARQUIVO.AsString;

  if (vTipoImpressao = 'P') then
  begin
    if (DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime > 0) then
      vDtSaida := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime
    else
      vDtSaida := getDate
  end
  else
    vDtSaida := DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_DT_TERMINO.AsDateTime;

  if (rbCompleto.Checked = True) then
    vOpcao := 'T'
  else
  if (rbDiaria.Checked = True) then
    vOpcao := 'D'
  else
  if (rbConsumo.Checked = True) then
    vOpcao := 'C';

  try
    UClassHospedagem.AbrirQueryRelatorioHospedagem(DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_ID.AsInteger,
                                                   DMHospedagem.fdqryLISTA_HOSPEDAGEMHOS_DT_INICIO.AsDateTime,
                                                   vDtSaida,
                                                   vOpcao);

    if (DMHospedagem.fdqryREL_HOSPEDAGEM.RecordCount > 0) then
    begin

      if FileExists(vImpArquivo) then
      begin
        DMHospedagem.frxREL_HOSPEDAGEM.Clear;
        DMHospedagem.frxREL_HOSPEDAGEM.LoadFromFile(vImpArquivo);

        DMHospedagem.frxREL_HOSPEDAGEM.variables['vEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMHospedagem.frxREL_HOSPEDAGEM.variables['vOpcao'] := QuotedStr(vOpcao);
        DMHospedagem.frxREL_HOSPEDAGEM.variables['vTituloRelatorio'] := QuotedStr('Resumo Hospedagem');

        if (DMHospedagem.fdqryREL_HOSPEDAGEMHOS_STATUS.AsString = 'F') then
          DMHospedagem.frxREL_HOSPEDAGEM.variables['vTituloRelatorio'] := QuotedStr('Fechamento da Hospedagem');

        DMHospedagem.frxREL_HOSPEDAGEM.PrepareReport(True);
        DMHospedagem.frxREL_HOSPEDAGEM.ShowReport(True);
      end
      else
        MessageDlg('Caminho do arquivo Fr3, não configurado.', mtInformation, [mbOK], 0);
    end
    else
      MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);

    UClassHospedagem.FecharQueryRelatorioHospedagem;
    Self.Close;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelOpcaoHospedagem.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  rbCompleto.SetFocus;
end;

end.
