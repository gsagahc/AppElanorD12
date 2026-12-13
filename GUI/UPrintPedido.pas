unit UPrintPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, NumPed;

type
  TFormImpressaoPedido = class(TForm)
    ButtonOK: TButton;
    NumPedido: TNumPed;
    procedure ButtonOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormImpressaoPedido: TFormImpressaoPedido;

implementation
Uses UPrincipal, UPrintPedidos, UFacadePedidos;

{$R *.dfm}

procedure TFormImpressaoPedido.ButtonOKClick(Sender: TObject);
var IdPedido:Integer;
    FacadePedido:TFacadePedidos;
begin
  IdPedido:=FacadePedido.retornaIdPedidoPeloDO(NumPedido.Text);
  Application.CreateForm(TFormPrintPedidos, FormPrintPedidos);
  FormPrintPedidos.carregarDadosPedido(IdPedido);
  FormPrintPedidos.RLReportPedido.PreviewModal;

  FormPrintPedidos.Free;
  Close;
end;

end.
