unit UManAlteracaoNCM;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManAlteracaoNCM = class(TFrmManPadrao)
    grpNCM: TGroupBox;
    edtNCMAtual: TJvComboEdit;
    grp1: TGroupBox;
    edtNCMNovo: TJvComboEdit;
    procedure edtNCMNovoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosNCM();
  public
    { Public declarations }
  end;

var
  frmManAlteracaoNCM: TfrmManAlteracaoNCM;

implementation

uses
  UntPesquisar, UClassNCM, UClassGlobal;

{$R *.dfm}

procedure TfrmManAlteracaoNCM.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAlteracaoNCM.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (edtNCMAtual.Text = EmptyStr) then
    raise Exception.Create('NCM Atual não pode ser vazio!');

  if (edtNCMNovo.Text = EmptyStr) then
    raise Exception.Create('NCM Novo não pode ser vazio!');

  UClassNCM.AlterarNCM(edtNCMAtual.Text, edtNCMNovo.Text);
  Self.Close;
end;

procedure TfrmManAlteracaoNCM.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  if (edtNCMNovo.Text = EmptyStr) then
    Exit;
  vNCM := UClassNCM.RetornarDadosNCM(edtNCMNovo.Text);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        edtNCMNovo.Clear;
        edtNCMNovo.SetFocus;
        raise Exception.Create('NCM informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TfrmManAlteracaoNCM.edtNCMNovoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NCM';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtNCMNovo.Text := UClassNCM.RetornarQueryPesquisa.FieldByName('ncm_codigo').AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManAlteracaoNCM.FormShow(Sender: TObject);
begin
  inherited;
  edtNCMAtual.Text := ParametroAbertura.pString01;
end;

end.
