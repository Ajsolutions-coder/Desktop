unit UManTransfEstoqueImportarProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxGroupBox, cxRadioGroup, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmManTransfEstoqueImportarProdutos = class(TFrmManPadrao)
    grpGrupo: TGroupBox;
    btnPesquisarGrupo: TSpeedButton;
    cbbGrupo: TcxLookupComboBox;
    grpMarca: TGroupBox;
    btnPesquisarMarca: TSpeedButton;
    cbbMarca: TcxLookupComboBox;
    grpOpcoesProdutos: TGroupBox;
    rdgrpOpcoesProduto: TcxRadioGroup;
    grpOpcoesQtde: TGroupBox;
    rdgrpOpcoesQtde: TcxRadioGroup;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  FrmManTransfEstoqueImportarProdutos: TFrmManTransfEstoqueImportarProdutos;
  vGrupo, vMarca, vOpcaoProduto, vOpcaoQtde: Integer;

implementation

{$R *.dfm}

uses UClassProdGrupo, UClassProdMarca, UClassTransfEstoque, UClassGlobal;

procedure TFrmManTransfEstoqueImportarProdutos.btnCancelarClick(
  Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManTransfEstoqueImportarProdutos.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassTransfEstoque.ImportarProdutos(vGrupo, vMarca, vOpcaoProduto, vOpcaoQtde);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoqueImportarProdutos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TFrmManTransfEstoqueImportarProdutos.FormShow(Sender: TObject);
begin
  inherited;
  UClassProdGrupo.AbrirQueryLista;
  UClassProdMarca.AbrirQueryLista;
end;

procedure TFrmManTransfEstoqueImportarProdutos.PreencherFiltros;
begin
  if (cbbGrupo.Text <> EmptyStr) then
    vGrupo   := cbbGrupo.Properties.ListSource.DataSet.FieldByName('pgru_id').AsInteger
  else
    vGrupo := 0;

  if (cbbMarca.Text <> EmptyStr) then
    vMarca   := cbbMarca.Properties.ListSource.DataSet.FieldByName('pmar_id').AsInteger
  else
    vMarca := 0;

  vOpcaoProduto := rdgrpOpcoesProduto.ItemIndex;
  vOpcaoQtde    := rdgrpOpcoesQtde.ItemIndex;
end;

end.
