unit UManConhecTranspEmail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxGroupBox, cxRadioGroup, Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxButtons, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Buttons;

type
  TFrmManConhecTranspEmail = class(TFrmManPadrao)
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    grpCliente: TGroupBox;
    edtEmail: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure rdgrpOpcoesExit(Sender: TObject);
    procedure rdgrpOpcoesPropertiesEditValueChanged(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManConhecTranspEmail: TFrmManConhecTranspEmail;

implementation

{$R *.dfm}

uses ULoadingNFe, UClassConhecimentoTransp, UClassCTE,
  UDMConhecimentoTransporte, UClassGlobal, UDMEmpresa;

procedure TFrmManConhecTranspEmail.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (rdgrpOpcoes.ItemIndex <> 0) and (edtEmail.Text = EmptyStr) then
      raise Exception.Create('Informe o e-mail do Destinatário.');

    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENVIANDO CT-e POR EMAIL', 'E');
    try
      UClassConhecimentoTransp.AdicionarCTeSelecionadas;
      UClassCTe.EnviarEmailCTe(DMConhecimentoTransp.fdtrnsConhecimentoTransp, edtEmail.Text);
      MessageDlg('CT-e  enviadas com Sucesso.', mtInformation, [mbOk], 0);
    finally
      DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP.Refresh;
      FreeAndNil(FrmLoadingNFe);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManConhecTranspEmail.btnFecharClick(Sender: TObject);
begin
  podeFechar := True;
  Self.Close;
end;

procedure TFrmManConhecTranspEmail.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  btnCancelar.Visible       := False;
  btnConfirmar.Visible     := True;
  btnFechar.Visible        := True;
  edtEmail.Enabled         := False;
  rdgrpOpcoes.SetFocus;
end;

procedure TFrmManConhecTranspEmail.rdgrpOpcoesExit(Sender: TObject);
begin
  inherited;
  if (rdgrpOpcoes.ItemIndex <> 2) then
    edtEmail.Clear;
  if (rdgrpOpcoes.ItemIndex = 1) then
  begin
    // Abrir Query Contador pra pegar email
    DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
    DMEmpresa.fdqryTB_EMP_CONTADOR.ParamByName('econ_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMEmpresa.fdqryTB_EMP_CONTADOR.Open;
    try
      edtEmail.Text :=DMEmpresa.fdqryTB_EMP_CONTADORECON_EMAIL.AsString;
    finally
      DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
    end;
  end;
end;

procedure TFrmManConhecTranspEmail.rdgrpOpcoesPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edtEmail.Enabled := rdgrpOpcoes.ItemIndex = 2;
end;

end.
