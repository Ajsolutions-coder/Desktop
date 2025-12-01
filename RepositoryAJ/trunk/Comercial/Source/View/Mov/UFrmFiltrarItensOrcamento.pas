unit UFrmFiltrarItensOrcamento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExControls, JvGradient, JvExExtCtrls, JvShape;

type
  TFrmFiltrarItensOrcamento = class(TForm)
    pnl1: TPanel;
    edtFiltroItem: TEdit;
    jvshp2: TJvShape;
    lblDescricao: TLabel;
    jvshp1: TJvShape;
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    vAcao: string;
  end;

var
  FrmFiltrarItensOrcamento: TFrmFiltrarItensOrcamento;


implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UClassProduto;

procedure TFrmFiltrarItensOrcamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  pCampo, pValor, pCodigo : string;
begin
  if (key = VK_ESCAPE) then
    ModalResult := mrCancel;

  if (edtFiltroItem.Text <> EmptyStr) then
  begin
    if (key = VK_RETURN) then
    begin
      // Verifica se EAN é de Etiqueta de balança
      if (Length(Trim(edtFiltroItem.Text)) >= 13) and (Copy(Trim(edtFiltroItem.Text), 01, 01) = DMOrcamento.fdqryTB_ECFECF_BAL_CODIGO.AsString) then
      begin
        pCodigo := EmptyStr;
        pCodigo := Copy(Trim(edtFiltroItem.Text),
                        DMOrcamento.fdqryTB_ECFECF_BAL_INICIO.AsInteger,
                        DMOrcamento.fdqryTB_ECFECF_BAL_TAMANHO.AsInteger);

        pValor := IntToStr(UClassProduto.RetonarProdutoCodBalanca(pCodigo));
      end
      else
        pValor := edtFiltroItem.Text;

      try
        UClassOrcamento.FiltrarQueryItens(pValor);
        if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount <= 0) then
          raise Exception.Create('');
        ModalResult := mrOk;
      except
        UClassOrcamento.LimparQueryItens();
        MessageDlg('Item não encontrado na venda!',  mtWarning, [mbOK], 0);
        edtFiltroItem.Clear;
        edtFiltroItem.SetFocus;
      end;
    end;
  end;
end;

procedure TFrmFiltrarItensOrcamento.FormShow(Sender: TObject);
begin
  if (vAcao = 'C') then
    lblDescricao.Caption := 'Informe o código de barras para Cancelar';
end;

end.
