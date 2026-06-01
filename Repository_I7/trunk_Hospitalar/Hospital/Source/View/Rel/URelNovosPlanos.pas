unit URelNovosPlanos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox,
  System.DateUtils;

type
  TfrmRelNovosPlanos = class(TFrmRelPadrao)
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpTipoData: TGroupBox;
    cbbTipo: TJvComboBox;
    chkDependentes: TCheckBox;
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
  frmRelNovosPlanos: TfrmRelNovosPlanos;
  vDataInicial, vDataFinal: TDate;
  vFiltro, vTipo, vDependente: string;

implementation

uses
  UClassCliente, UDMClienteRelatorios, UClassGlobal;

{$R *.dfm}

procedure TfrmRelNovosPlanos.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      UClassCliente.RelatorioNovosClientes(vTipo, vDependente, vDataInicial, vDataFinal);

      if ((DMClienteRelatorios.fdqryRelatorioNovosClientes.RecordCount +
          DMClienteRelatorios.fdqryRelatorioNovosDependentes.RecordCount) > 0)
      then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    finally
      DMClienteRelatorios.fdqryRelatorioNovosClientes.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmRelNovosPlanos.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  cbbTipo.SetFocus;
  tsConfRDPrint.TabVisible := False;
end;

procedure TfrmRelNovosPlanos.GerarRelatorio;
begin
  try
    DMClienteRelatorios.frxRelatorioNovosClientes.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMClienteRelatorios.frxRelatorioNovosClientes.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMClienteRelatorios.frxRelatorioNovosClientes.variables['vTipo']            := QuotedStr(vTipo);
    DMClienteRelatorios.frxRelatorioNovosClientes.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;

end;

procedure TfrmRelNovosPlanos.PreencherFiltros;
begin
  vDataInicial := 0;
  vDataFinal   := 0;
  vTipo        := EmptyStr;
  vDependente  := EmptyStr;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  case cbbTipo.ItemIndex of
    0 : vTipo := 'P';
    1 : vTipo := 'E';
  end;

  if chkDependentes.Checked then
    vDependente := 'S'
  else
    vDependente := 'N';

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;
  vFiltro := vFiltro + ' \ Tipo: ' + cbbTipo.Text;

end;

end.
