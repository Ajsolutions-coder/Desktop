unit UnitfrmNovoSQL;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Vcl.Graphics, Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs, ExtCtrls, StdCtrls, ACBrBase, ACBrEnterTab, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxButtons,
  Data.DB, Vcl.Grids, Vcl.DBGrids, Vcl.Mask, Vcl.Samples.Spin, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.ComCtrls, cxControls, cxContainer, cxEdit,
  cxRichEdit, cxTextEdit, cxMemo, Vcl.OleCtrls, SHDocVw, MSHTML, ActiveX,
  dxGDIPlusClasses;

type
  TfrmNovoSQL = class(TForm)
    pnlDadosPrincipais: TPanel;
    lbl_nome: TLabel;
    lbl_descricao: TLabel;
    edt_nome: TEdit;
    edt_descricao: TEdit;
    pnlControles: TPanel;
    btnCancelar: TcxButton;
    btnSalvar: TcxButton;
    ACBrEnterTab1: TACBrEnterTab;
    Label2: TLabel;
    sp_timer: TSpinEdit;
    chkAlerta: TCheckBox;
    chkExportar: TCheckBox;
    pgcDetalhes: TPageControl;
    tsSQL: TTabSheet;
    memSQL: TMemo;
    DBGrid1: TDBGrid;
    pnlControle: TPanel;
    btnExec: TcxButton;
    tsApp: TTabSheet;
    mmo1: TcxMemo;
    RichEdit1: TRichEdit;
    tsHTML: TTabSheet;
    WebBrowser: TWebBrowser;
    tsExemploVarios: TTabSheet;
    Memo1: TMemo;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnExecClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure pgcDetalhesChange(Sender: TObject);
  private
    { Private declarations }
  public
    CodigoForm, TagNovoRel: integer;
    // codigoform = 1, 2 e 3
  end;

var
  frmNovoSQL: TfrmNovoSQL;

const
  HTMLContent =
    '<!DOCTYPE html>' +
    '<html lang="pt-BR">' +
    '<head>' +
    '    <meta charset="UTF-8">' +
    '    <meta name="viewport" content="width=device-width, initial-scale=1.0">' +
    '    <title>Campos de Saída da SQL</title>' +
    '    <style>' +
    '        body {' +
    '            font-family: Arial, sans-serif;' +
    '            line-height: 1.6;' +
    '            margin: 20px;' +
    '        }' +
    '        h3 {' +
    '            color: #333;' +
    '        }' +
    '        h4 {' +
    '            color: #555;' +
    '        }' +
    '        ul {' +
    '            margin: 10px 0 20px 20px;' +
    '        }' +
    '        li {' +
    '            margin-bottom: 10px;' +
    '        }' +
    '        pre {' +
    '            background-color: #f4f4f4;' +
    '            border: 1px solid #ddd;' +
    '            padding: 10px;' +
    '            overflow-x: auto;' +
    '            font-family: ''Courier New'', Courier, monospace;' +
    '        }' +
    '    </style>' +
    '</head>' +
    '<body>' +
    '    <h3>Campos de Saída da SQL</h3>' +
    '    <h4>Obrigatórios:</h4>' +
    '    <ul>' +
    '        <li><strong>descricao</strong>: Representa a informação que será analisada e corresponde ao eixo X dos gráficos. Exemplos: Mês, Vendedor, Produto.</li>' +
    '        <li><strong>campo</strong>: Representa a descrição do valor principal a ser analisado, correspondente ao eixo Y dos gráficos. Exemplos: Valor vendido, Total a receber.</li>' +
    '        <li><strong>valor</strong>: É o valor principal a ser analisado, correspondente ao eixo Y dos gráficos. Trata-se do valor numérico descrito no campo <em>campo</em>.</li>' +
    '    </ul>' +
    '    <h4>Opcionais:</h4>' +
    '    <p>Alguns gráficos, como os de Linhas e Colunas, permitem a análise de mais de um valor. Para isso, há até 4 campos adicionais:</p>' +
    '    <ul>' +
    '        <li><strong>campo2</strong>: Descrição do segundo valor a ser analisado no eixo Y. Exemplo: Valor Nota Fiscal.</li>' +
    '        <li><strong>valor2</strong>: Valor numérico correspondente ao campo <strong>campo2</strong>.</li>' +
    '        <li><strong>campo3</strong>: Descrição do terceiro valor a ser analisado no eixo Y. Exemplo: Valor a pagar.</li>' +
    '        <li><strong>valor3</strong>: Valor numérico correspondente ao campo <strong>campo3</strong>.</li>' +
    '        <li><strong>campo4</strong>: Descrição do quarto valor a ser analisado no eixo Y. Exemplo: Custo.</li>' +
    '        <li><strong>valor4</strong>: Valor numérico correspondente ao campo <strong>campo4</strong>.</li>' +
    '        <li><strong>campo5</strong>: Descrição do quinto valor a ser analisado no eixo Y. Exemplo: Valor comissão.</li>' +
    '        <li><strong>valor5</strong>: Valor numérico correspondente ao campo <strong>campo5</strong>.</li>' +
    '    </ul>' +
    '    <h3>Possíveis Filtros da SQL</h3>' +
    '    <ul>' +
    '        <li><strong>empresa</strong></li>' +
    '        <li><strong>vendedor</strong></li>' +
    '        <li><strong>data_inicial</strong></li>' +
    '        <li><strong>data_inicial</strong></li>' +
    '        <li><strong>data_final</strong></li>' +
    '        <li><strong>usuario</strong>: É o vendedor que está logado.</li>' +
    '    <h3>Exemplo de SQL para visualizar o faturamento mensal do ano de 2024, podendo filtrar por empresa e por vendedor:</h3>' +
    '    <pre>' +
    'SELECT' + sLineBreak +
    '    EXTRACT(MONTH FROM tb_pedido_venda.pev_dt_faturamento) AS mes,' + sLineBreak +
    '    (CASE EXTRACT(MONTH FROM tb_pedido_venda.pev_dt_faturamento)' + sLineBreak +
    '        WHEN 1 THEN ''JAN''' + sLineBreak +
    '        WHEN 2 THEN ''FEV''' + sLineBreak +
    '        WHEN 3 THEN ''MAR''' + sLineBreak +
    '        WHEN 4 THEN ''ABR''' + sLineBreak +
    '        WHEN 5 THEN ''MAI''' + sLineBreak +
    '        WHEN 6 THEN ''JUN''' + sLineBreak +
    '        WHEN 7 THEN ''JUL''' + sLineBreak +
    '        WHEN 8 THEN ''AGO''' + sLineBreak +
    '        WHEN 9 THEN ''SET''' + sLineBreak +
    '        WHEN 10 THEN ''OUT''' + sLineBreak +
    '        WHEN 11 THEN ''NOV''' + sLineBreak +
    '        WHEN 12 THEN ''DEZ''' + sLineBreak +
    '      END || ''-'' || SUBSTRING(EXTRACT(YEAR FROM tb_pedido_venda.pev_dt_faturamento) FROM 3 FOR 4)) AS descricao,' + sLineBreak +
    '    ''Valor Total'' AS campo,' + sLineBreak +
    '    ''Valor Nota'' AS campo_2,' + sLineBreak +
    '    ''Valor Comissao'' AS campo_3,' + sLineBreak +
    '    COALESCE(SUM(COALESCE(tb_pedido_venda.pev_valor_total, 0)), 0) AS valor,' + sLineBreak +
    '    COALESCE(SUM(IIF((COALESCE(tb_nota_fiscal.nf_status, '''') IN (''T'', ''A'', ''S'', ''N'', ''E'')), tb_pedido_venda.pev_total_nota, 0)), 0) AS valor_2,' + sLineBreak +
    '    COALESCE(SUM(COALESCE(tb_pedido_venda.pev_valor_comissao, 0)), 0) AS valor_3' + sLineBreak +
    'FROM tb_pedido_venda' + sLineBreak +
    '    LEFT OUTER JOIN tb_nota_fiscal' + sLineBreak +
    '    ON (tb_pedido_venda.pev_empresa = tb_nota_fiscal.nf_empresa)' + sLineBreak +
    '    AND (tb_pedido_venda.pev_nota_fiscal = tb_nota_fiscal.nf_id)' + sLineBreak +
    'WHERE' + sLineBreak +
    '    EXTRACT(YEAR FROM tb_pedido_venda.pev_dt_faturamento) = 2024' + sLineBreak +
    '    AND (coalesce(:empresa, 0) = 0 OR tb_pedido_venda.pev_empresa = :empresa)' + sLineBreak +
    '    AND (tb_pedido_venda.pev_status = ''F'')' + sLineBreak +
    '    AND (coalesce(:vendedor, 0) = 0 OR tb_pedido_venda.pev_vendedor = :vendedor)' + sLineBreak +
    'GROUP BY' + sLineBreak +
    '    1, 2, 3, 4, 5' + sLineBreak +
    'ORDER BY 1;' +
    '    </pre>' +
    '</body>' +
    '</html>';



implementation

uses UnitfrmGeradorSQL, SqlExpr, UDMGeradorSQL, UClassGlobal;

{$R *.dfm}

procedure TfrmNovoSQL.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfrmNovoSQL.btnSalvarClick(Sender: TObject);
var
  PastaMae, FileName: string;
  stRelatorio: TFileStream;
  sql: WideString;
begin

  if pos('DELETE', UpperCase(memSQL.text))>0 then
  begin
      ShowMessage('SQL Inválido!');
      exit;
  end;

  if pos('UPDATE', UpperCase(memSQL.text))>0 then
  begin
      ShowMessage('SQL Inválido!');
      exit;
  end;
  Sql := memSQL.text;
  Sql := StringReplace(Sql, '<empresa>', Inttostr(TGlobal.GetInstance.EmpId),[rfReplaceAll]);
  Sql := StringReplace(Sql, '<usuario>', Inttostr(TGlobal.GetInstance.UsuId),[rfReplaceAll]);
  Sql := StringReplace(Sql, '<id>', Inttostr(0),[rfReplaceAll]);
  Sql := StringReplace(SQL, '<variosids>', '0', [rfReplaceAll]);

  DMGeradorSQL.fdqry_novo.Close;
  DMGeradorSQL.fdqry_novo.SQL.text := Sql;
  DMGeradorSQL.fdqry_novo.open;


  if (edt_nome.text = '') then
  begin
    MessageDlg('Informe o Nome do SQL!', mtWarning, [mbOK], 0);
    edt_nome.SetFocus;
    abort;
  end;
  ModalResult := mrOk;

//  if CodigoForm = 1 then
//  begin
//    PastaMae := frmGeradorSQL.Tree_PastaRelatorio.PegaCdPasta
//      (frmGeradorSQL.Tree_PastaRelatorio.selected);
//    DMGeradorSQL.fdqry_relatorios.insert;
//    DMGeradorSQL.fdqry_relatoriosCDARQUIVO.value := inttostr(TagNovoRel);
//    DMGeradorSQL.fdqry_relatoriosCDPASTAMAE.value := PastaMae;
//    DMGeradorSQL.fdqry_relatoriosNOME.value := edt_nome.text;
//    DMGeradorSQL.fdqry_relatoriosDESCRICAO.value := edt_descricao.text;
//    DMGeradorSQL.fdqry_relatoriosARQUIVO.asstring := memSQL.lines.text;
//    DMGeradorSQL.fdqry_relatoriosTIMER.Value := sp_timer.Value;
//    DMGeradorSQL.fdqry_relatorios.Post;
//    DMGeradorSQL.fdtrnsSQL.CommitRetaining;
//  end;
//
//  if CodigoForm = 2 then
//  begin
//    DMGeradorSQL.fdqry_relatorios.edit;
//    DMGeradorSQL.fdqry_relatoriosNOME.value := edt_nome.text;
//    DMGeradorSQL.fdqry_relatoriosDESCRICAO.value := edt_descricao.text;
//    DMGeradorSQL.fdqry_relatoriosARQUIVO.asstring := memSQL.lines.text;
//    DMGeradorSQL.fdqry_relatoriosTIMER.value := sp_timer.Value;
//    DMGeradorSQL.fdqry_relatorios.Post;
//    DMGeradorSQL.fdtrnsSQL.CommitRetaining;
//  end;
//
//  frmGeradorSQL.ModificouRelatorios := true;
//  frmGeradorSQL.MostraRelatorios(Sender);
//  Close;
end;

procedure TfrmNovoSQL.btnExecClick(Sender: TObject);
var sql: WideString;
begin
  if pos('DELETE', UpperCase(memSQL.text))>0 then
  begin
      ShowMessage('SQL Inválido!');
      exit;
  end;

  if pos('UPDATE', UpperCase(memSQL.text))>0 then
  begin
      ShowMessage('SQL Inválido!');
      exit;
  end;

  Sql := memSQL.text;
  Sql := StringReplace(Sql, '<empresa>', Inttostr(TGlobal.GetInstance.EmpId),[rfReplaceAll]);
  Sql := StringReplace(Sql, '<usuario>', Inttostr(TGlobal.GetInstance.UsuId),[rfReplaceAll]);
  Sql := StringReplace(Sql, '<id>', Inttostr(0),[rfReplaceAll]);
  Sql := StringReplace(SQL, '<variosids>', '0', [rfReplaceAll]);
  DMGeradorSQL.fdqry_novo.Close;
  DMGeradorSQL.fdqry_novo.SQL.text := sql;
  DMGeradorSQL.fdqry_novo.open;

end;

procedure TfrmNovoSQL.FormCreate(Sender: TObject);
begin
  RichEdit1.Clear;

  // Adicionando títulos
  RichEdit1.SelAttributes.Size := 12;
  RichEdit1.SelAttributes.Style := [fsBold];
  RichEdit1.Lines.Add('### Campos de Saída da SQL');
  RichEdit1.Lines.Add('');

  // Subtítulo
  RichEdit1.SelAttributes.Size := 10;
  RichEdit1.SelAttributes.Style := [fsBold];
  RichEdit1.Lines.Add('#### Obrigatórios:');
  RichEdit1.Lines.Add('');

  // Lista de itens
  RichEdit1.SelAttributes.Style := [];
  RichEdit1.Lines.Add('- descricao: Representa a informação que será analisada e corresponde ao eixo X dos gráficos. Exemplos: Mês, Vendedor, Produto.');
  RichEdit1.Lines.Add('');
  RichEdit1.Lines.Add('- campo: Representa a descrição do valor principal a ser analisado, correspondente ao eixo Y dos gráficos. Exemplos: Valor vendido, Total a receber.');
  RichEdit1.Lines.Add('');
  RichEdit1.Lines.Add('- valor: É o valor principal a ser analisado, correspondente ao eixo Y dos gráficos. Trata-se do valor numérico descrito no campo "campo".');
  RichEdit1.Lines.Add('');

  // Subtítulo para opcionais
  RichEdit1.SelAttributes.Style := [fsBold];
  RichEdit1.Lines.Add('#### Opcionais:');
  RichEdit1.Lines.Add('');

  // Mais texto
  RichEdit1.SelAttributes.Style := [];
  RichEdit1.Lines.Add('Alguns gráficos, como os de Linhas e Colunas, permitem a análise de mais de um valor. Para isso, há até 5 campos adicionais:');
  RichEdit1.Lines.Add('');

  // Exemplo de SQL
  RichEdit1.SelAttributes.Style := [fsBold];
  RichEdit1.Lines.Add('### Exemplo de SQL:');
  RichEdit1.Lines.Add('');
  RichEdit1.SelAttributes.Style := [fsItalic];
  RichEdit1.Lines.Add('SELECT');
  RichEdit1.Lines.Add('    EXTRACT(MONTH FROM data_venda) AS descricao,');
  RichEdit1.Lines.Add('    ''Faturamento Mensal'' AS campo,            ');
  RichEdit1.Lines.Add('    SUM(valor_venda) AS valor');
  RichEdit1.Lines.Add('FROM');
  RichEdit1.Lines.Add('    vendas');
  RichEdit1.Lines.Add('WHERE');
  RichEdit1.Lines.Add('    EXTRACT(YEAR FROM data_venda) = 2024;');
end;

procedure TfrmNovoSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = vk_ESCAPE) then
    btnCancelar.Click
  else if (Key = vk_F12) then
    btnSalvar.Click;
end;

procedure TfrmNovoSQL.FormShow(Sender: TObject);
begin
  pgcDetalhes.ActivePageIndex := 0;
  DMGeradorSQL.fdqry_novo.Close;
end;

procedure TfrmNovoSQL.pgcDetalhesChange(Sender: TObject);
var
  Stream: TStringStream;
  PersistStreamInit: IPersistStreamInit;
  MemoryStream: TStreamAdapter;
begin

  if (pgcDetalhes.ActivePage = tsHTML) then
  begin
    Stream := TStringStream.Create(HTMLContent, TEncoding.UTF8);
    try
      // Navega para 'about:blank' antes de carregar o conteúdo
      WebBrowser.Navigate('about:blank');
      while WebBrowser.ReadyState <> READYSTATE_COMPLETE do
        Application.ProcessMessages;

      if Assigned(WebBrowser.Document) then
      begin
        PersistStreamInit := WebBrowser.Document as IPersistStreamInit;
        MemoryStream := TStreamAdapter.Create(Stream);
        PersistStreamInit.Load(MemoryStream);
      end;
    finally
      Stream.Free;
    end;
  end;
end;

end.
