unit UManRecepcaoPedidoCompraGrade;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms,











  cxStyles,
  cxGridLevel,
  cxGridDBTableView,
  cxGrid, Vcl.StdCtrls, Vcl.AppEvnts, ACBrEnterTab, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses, ACBrBase,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView;

type
  TFrmManRecepcaoPedidoCompraGrade = class(TForm)
    ACBrEnterTab: TACBrEnterTab;
    ApplicationEvents: TApplicationEvents;
    cxstylrpstryCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    edtFiltro: TEdit;
    cxgrdItensGrade: TcxGrid;
    cxgrdbtblvwItensDBTableView1: TcxGridDBTableView;
    cxgrdlvlItensLevel1: TcxGridLevel;
    cxgrdbclmnItensDBTableView1PDCI_GRADE: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1GRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensDBTableView1PDCI_SEQUENCIA: TcxGridDBColumn;
    cxstyl1: TcxStyle;
    cxgrdbclmnItensDBTableView1PDCI_REFERENCIA: TcxGridDBColumn;
    procedure cxgrdbtblvwItensDBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtFiltroChange(Sender: TObject);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManRecepcaoPedidoCompraGrade: TFrmManRecepcaoPedidoCompraGrade;

implementation

{$R *.dfm}

uses UDMRecepcaoPedidoCompra;

procedure TFrmManRecepcaoPedidoCompraGrade.cxgrdbtblvwItensDBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
  begin
    ModalResult := mrOk;
  end;
end;

procedure TFrmManRecepcaoPedidoCompraGrade.edtFiltroChange(Sender: TObject);
var
  vCampo, vValor: string;
begin
  if (edtFiltro.Text >= 'A') and (edtFiltro.Text <= 'Z') then
     vCampo := 'gra_descricao';
  vValor := edtFiltro.Text;
  DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.Filtered := False;
  if vValor <> EmptyStr then
  begin
    DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.Filter :=  vCampo + ' like ' + QuotedStr('%'+ vValor + '%');
    DMRecepcaoPedidoCompra.fdqryPESQUISA_GRADE_ITEM.Filtered := True;
  end;
end;

procedure TFrmManRecepcaoPedidoCompraGrade.edtFiltroKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) or (Key = VK_DOWN) then
    cxgrdItensGrade.SetFocus;
end;

procedure TFrmManRecepcaoPedidoCompraGrade.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
  end;
end;

end.
