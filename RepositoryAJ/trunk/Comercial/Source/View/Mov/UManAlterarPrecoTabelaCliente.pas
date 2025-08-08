unit UManAlterarPrecoTabelaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits;

type
  TfrmManAlterarPrecoTabelaCliente = class(TFrmManPadrao)
    grpTipo: TGroupBox;
    grpPorcentagem: TGroupBox;
    cbbTipo: TJvComboBox;
    edtPorcentagem: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManAlterarPrecoTabelaCliente: TfrmManAlterarPrecoTabelaCliente;

implementation

uses
  UClassCliente, UDMCliente;

{$R *.dfm}


procedure TfrmManAlterarPrecoTabelaCliente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAlterarPrecoTabelaCliente.btnConfirmarClick(Sender: TObject);
var
  vTipo: string;
begin
  inherited;
  if (MessageDlg('Deseja realmente alterar os preços da tabela do Cliente?', mtConfirmation, mbYesNo, 0) = mrYes) then
  begin
    if (cbbTipo.ItemIndex = 0) then
      vTipo := 'A'
    else
      vTipo := 'D';
    UClassCliente.AtualizarPrecoTabelaCliente(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger, vTipo, edtPorcentagem.Value);
    MessageDlg('Tabela alterada com sucesso.', mtInformation, [mbOK], 0);
    Self.Close;
  end;
end;

procedure TfrmManAlterarPrecoTabelaCliente.FormShow(Sender: TObject);
begin
  inherited;
  cbbTipo.SetFocus;
end;

end.
