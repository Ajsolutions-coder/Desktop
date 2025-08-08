unit UManImportaArquivoProcedimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, JvBaseDlg,
  JvSelectDirectory, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxProgressBar, Vcl.Samples.Gauges, Vcl.Menus, cxButtons;

type
  TfrmManImportaArquivoProcedimento = class(TFrmManPadrao)
    edtCaminho: TJvComboEdit;
    lbl1: TLabel;
    JvSelectDirectory1: TJvSelectDirectory;
    pbStatus: TGauge;
    procedure edtCaminhoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure ImportarArquivo(pCaminho: string);
  public
    { Public declarations }
  end;

var
  frmManImportaArquivoProcedimento: TfrmManImportaArquivoProcedimento;

implementation

uses
  UClassGlobal, UClassProcedimento, UDMProcedimento;

{$R *.dfm}

procedure TfrmManImportaArquivoProcedimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManImportaArquivoProcedimento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if not(ValidarCampos(mensagem)) then
      raise Exception.Create(mensagem);
    if (MessageDlg('Deseja realmente importar o arquivo?', mtConfirmation, mbYesNo, 0) = mrNo) then
        Exit;
    ImportarArquivo(edtCaminho.Text + '\tb_procedimento.txt');
    MessageDlg('Procedimentos importados com sucesso.', mtInformation, [mbOK], 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProcedimento.fdqryTB_PROCEDIMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManImportaArquivoProcedimento.edtCaminhoButtonClick(
  Sender: TObject);
begin
  inherited;
  if (JvSelectDirectory1.Execute) then
    edtCaminho.Text :=  JvSelectDirectory1.Directory;
end;

procedure TfrmManImportaArquivoProcedimento.ImportarArquivo(pCaminho: string);
var
  vArqProcedimento: TextFile;
  vLinha: string;
  vNumeroLinhas: Integer;
begin
  try
    vNumeroLinhas := 0;
    pbStatus.Progress := 0;
    pbStatus.MinValue := 1;
    pbStatus.MaxValue := UClassProcedimento.NumeroDeLinhasTXT(pCaminho);
    AssignFile(vArqProcedimento, pCaminho);
    {$I-}         // desativa a diretiva de Input
    Reset(vArqProcedimento);
    {$I+}
    while (not eof(vArqProcedimento)) do
    begin
      readln(vArqProcedimento, vLinha);
      UClassProcedimento.SalvarDadosArquivo(vLinha);
      vNumeroLinhas := vNumeroLinhas + 1;
      pbStatus.Progress := vNumeroLinhas;
    end;
  finally
    CloseFile(vArqProcedimento);
  end;
end;

function TfrmManImportaArquivoProcedimento.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAMINHO', edtCaminho.Text)) then
  begin
    edtCaminho.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
