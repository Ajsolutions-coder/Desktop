unit URelSuprimentoSangria;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, RDprint, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils;

type
  TfrmRelSuprimentoSangria = class(TFrmRelPadrao)
    pnl5: TPanel;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpTipo: TGroupBox;
    cbbTipo: TJvComboBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;

  public
    { Public declarations }
  end;

var
  frmRelSuprimentoSangria: TfrmRelSuprimentoSangria;
  vTipo, vFiltro : string;
  vEmissaoInicial, vEmissaoFinal: TDate;

implementation

uses
  UClassGlobal, UDMFechamentoCaixa, UClassFechamentoCaixa;

{$R *.dfm}

procedure TfrmRelSuprimentoSangria.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;

      if (vEmissaoInicial <= 0) then
      begin
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vEmissaoInicial > vEmissaoFinal) then
      begin
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      UClassFechamentoCaixa.AbrirQueryRelatorioSuprimentoSangria(vTipo, vEmissaoInicial, vEmissaoFinal);

      if (DMFechamentoCaixa.fdqryREL_SUP_SAN.RecordCount > 0)  then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);

    finally
        DMFechamentoCaixa.fdqryREL_SUP_SAN.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelSuprimentoSangria.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtEmissaoInicial.Date := StartOfTheMonth(getNow);
  edtEmissaoFinal.Date := EndOfTheMonth(getNow);
  cbbTipo.SetFocus;
end;

procedure TfrmRelSuprimentoSangria.GerarRelatorio;
begin
  try
    DMFechamentoCaixa.frxREL_SUP_SAN.variables['vDescFiltros'] := QuotedStr(vFiltro);
    DMFechamentoCaixa.frxREL_SUP_SAN.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMFechamentoCaixa.frxREL_SUP_SAN.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelSuprimentoSangria.PreencherFiltros;
begin
  vTipo             := EmptyStr;
  vEmissaoInicial   := 0;
  vEmissaoFinal     := 0;

  case (cbbTipo.ItemIndex) of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'R';
    2 : vTipo := 'S';
  end;

  vEmissaoInicial  := edtEmissaoInicial.Date;
  vEmissaoFinal    := edtEmissaoFinal.Date;

  if (vEmissaoInicial > 0) and (vEmissaoFinal > 0) then
    vFiltro := 'Período: ' + edtEmissaoInicial.Text + ' até ' + edtEmissaoFinal.Text
  else
    vFiltro := EmptyStr;
end;

end.
