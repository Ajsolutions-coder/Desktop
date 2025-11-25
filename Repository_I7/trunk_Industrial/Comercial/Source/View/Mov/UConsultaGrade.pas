unit UConsultaGrade;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls, Vcl.AppEvnts, ACBrBase, ACBrEnterTab;

type
  TFrmConsultaGrade = class(TForm)
    edtFiltro: TEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItensDBTableView1: TcxGridDBTableView;
    cxgrdlvlItensLevel1: TcxGridLevel;
    cxgrdbclmnItensDBTableView1PRDG_GRADE: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PRDG_REFERENCIA: TcxGridDBColumn;
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    cxstyl1: TcxStyle;
    procedure cxgrdbtblvwItensDBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure edtFiltroChange(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConsultaGrade: TFrmConsultaGrade;

implementation

{$R *.dfm}

uses UDMGrade, UDMProduto;

procedure TFrmConsultaGrade.cxgrdbtblvwItensDBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
  begin
    ModalResult := mrOk;
  end;
end;

procedure TFrmConsultaGrade.edtFiltroChange(Sender: TObject);
var
  vCampo, vValor: string;
begin
  if (edtFiltro.Text >= 'A') and (edtFiltro.Text <= 'Z') then
     vCampo := 'gra_descricao';
  vValor := edtFiltro.Text;
  DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Filtered := False;
  if vValor <> EmptyStr then
  begin
    DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Filter :=  vCampo + ' like ' + QuotedStr('%'+ vValor + '%');
    DMProduto.fdqryPESQUISA_PRODUTO_GRADE.Filtered := True;
  end;
end;

procedure TFrmConsultaGrade.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) or (Key = VK_DOWN) then
    cxgrdItens.SetFocus;
end;

procedure TFrmConsultaGrade.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
  end;
end;

end.
