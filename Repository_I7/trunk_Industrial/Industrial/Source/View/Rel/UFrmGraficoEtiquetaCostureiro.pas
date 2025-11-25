unit UFrmGraficoEtiquetaCostureiro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, Vcl.StdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, RDprint, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TFrmGraficoEtiquetaCostureiro = class(TFrmRelPadrao)
    grpGondola1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  FrmGraficoEtiquetaCostureiro: TFrmGraficoEtiquetaCostureiro;
  vDataInicial, vDataFinal: TDate;
  vTitulo: string;

implementation

{$R *.dfm}

uses UClassEtiqueta, UDMEtiqueta, UClassGlobal;

procedure TFrmGraficoEtiquetaCostureiro.btnConfirmarClick(Sender: TObject);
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

      UClassEtiqueta.AbrirQueryRelGraficoEtiquetas(vDataInicial, vDataFinal);

      if (DMEtiqueta.fdqryGrafico_Etiqueta.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro foi encontrado.', mtError, [mbOK], 0);
    finally
      DMEtiqueta.fdqryLISTA_ETIQUETA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmGraficoEtiquetaCostureiro.PreencherFiltros;
begin
  vDataInicial   := 0;
  vDataFinal     := 0;

  vDataInicial   := edtDataInicial.Date;
  vDataFinal     := edtDataFinal.Date;

  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date > 0))  then
    vTitulo := vTitulo + ('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text);
end;

procedure TFrmGraficoEtiquetaCostureiro.GerarRelatorio;
begin
  // Vou inibir este dados, pois, no gráfico não quero que saiam.
  { DMEtiqueta.frxGrafico_Etiqueta.Variables['vNomeEmpresa'] := TGlobal.GetInstance.EmpFantasia + sLineBreak +
                                                       TGlobal.GetInstance.EmpEndereco + ', ' +
                                                       TGlobal.GetInstance.EmpNumero   + sLineBreak +
                                                       TGlobal.GetInstance.CidNome     + ' - ' +
                                                       TGlobal.GetInstance.EstSigla    + ' - ' +
                                                       TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep);
  DMEtiqueta.frxGrafico_Etiqueta.variables['vDescFiltros'] := QuotedStr(vTitulo);   }

  DMEtiqueta.frxGrafico_Etiqueta.ShowReport();

end;


procedure TFrmGraficoEtiquetaCostureiro.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassEtiqueta.FecharQueryRelEtiquetas;
end;

procedure TFrmGraficoEtiquetaCostureiro.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.SetFocus;
end;

end.
