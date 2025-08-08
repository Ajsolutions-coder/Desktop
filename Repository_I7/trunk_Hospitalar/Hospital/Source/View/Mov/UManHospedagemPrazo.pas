unit UManHospedagemPrazo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.Menus, cxButtons,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, UDMHospedagem, UClassHospedagem, UClassGlobal;

type
  TFrmManHospedagemPrazo = class(TFrmManPadrao)
    grpRecContabil: TGroupBox;
    pnlRecebimento: TPanel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRECEBIMENTOS: TcxGridDBTableView;
    cxgrdbtblvwRECEBIMENTOSREC_SEQ: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSREC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSREC_DIAS: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSREC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSREC_VALOR: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    pnlControle: TPanel;
    Label31: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtIntervaloDias: TJvCalcEdit;
    edtParcelas: TJvCalcEdit;
    edtValor: TJvCalcEdit;
    btnParcelar: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnParcelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManHospedagemPrazo: TFrmManHospedagemPrazo;

implementation

uses
  UClassCliente, UDMCliente;

{$R *.dfm}

procedure TFrmManHospedagemPrazo.AjustarControleTela(pSituacao: string);
var
  vCliente: TCliente;
begin
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;

  if (pSituacao = 'SHOW') then
  begin
    edtValor.Value := ParametroAbertura.pCurrency01;

    if not(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsString = EmptyStr) then
    begin
      try
        vCliente := UClassCliente.RetornarDadosCliente(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger);
        if (vCliente.CliId > 0) then
        begin
          edtIntervaloDias.Text := IntToStr(vCliente.CliIntervalo);

          if (vCliente.CliNrParcelas > 0) then
            edtParcelas.Text := IntToStr(vCliente.CliNrParcelas);
        end;

      finally
        FreeAndNil(vCliente);
      end;
    end;
    edtParcelas.SetFocus;
    //cxgrdRecebimentos.SetFocus;
  end
  else
  if (pSituacao = 'PARCELAR') then
  begin
  end;
end;

procedure TFrmManHospedagemPrazo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManHospedagemPrazo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManHospedagemPrazo.btnParcelarClick(Sender: TObject);
begin
  inherited;
  try
    if not(edtValor.Value > 0) then
    begin
      edtValor.SetFocus;
      raise Exception.Create('Valor informado deve ser maior que zero.');
    end;
    UClassHospedagem.GerarParcelasPDV(StrToIntDef(edtParcelas.Text, 0), StrToIntDef(edtIntervaloDias.Text, 0), edtValor.Value);
    AjustarControleTela('PARCELAR');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagemPrazo.FormShow(Sender: TObject);
begin
  inherited;
  edtValor.Value    := (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_VALOR_DIFERENCA.AsCurrency * -1);

  if (DMHospedagem.fdmtbRECEBIMENTO.RecordCount > 0) then
    edtParcelas.Value := DMHospedagem.fdmtbRECEBIMENTO.RecordCount;

  AjustarControleTela('SHOW');
end;

end.
