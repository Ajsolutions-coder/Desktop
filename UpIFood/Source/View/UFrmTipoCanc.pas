unit UFrmTipoCanc;

interface

uses  typinfo,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImageComboBox,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxTextEdit, Vcl.ExtCtrls;

type
  TFrmTipoCanc = class(TForm)
    pnlPesquisa: TPanel;
    edtPesquisa: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    fdmtbTipoCanc: TFDMemTable;
    dsTipoCanc: TDataSource;
    fdmtbTipoCancdescricao: TStringField;
    fdmtbTipoCanccodigo: TIntegerField;
    cxgrdCadastroDBTableView1descricao: TcxGridDBColumn;
    cxgrdCadastroDBTableView1codigo: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmTipoCanc: TFrmTipoCanc;

implementation

{$R *.dfm}

uses iFood.Types;

procedure TFrmTipoCanc.FormShow(Sender: TObject);
var
  x: TiFoodCancelCode;
begin
  fdmtbTipoCanc.Open;
  for x := Low(TiFoodCancelCode) to High(TiFoodCancelCode) do
  begin
    fdmtbTipoCanc.Insert;
//    fdmtbTipoCancdescricao.AsString := CancelCodeToStrDesc( GetEnumName(TypeInfo(TiFoodCancelCode), integer(x)) );

//    fdmtbTipoCanccodigo.AsString := x;
    fdmtbTipoCanc.post;
  end
end;

end.
