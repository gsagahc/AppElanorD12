unit UFacadeEstoque;
interface
Uses DB, System.Classes, UControllerEstoque, UFacade;
type
  { Façade }
  TFacadeEstoque = class(TFacade)
  private
  public
  procedure atualizaEstoque(idProduto, IdEstoque: integer; Quantidade:Real);
 end;
implementation

{ TFacadeEstoque }

procedure TFacadeEstoque.atualizaEstoque(idProduto, IdEstoque: integer; Quantidade:Real);
var Controller:TControllerEstoque;
begin
  Controller:=TControllerEstoque.Create;
  Controller.atualizaEstoque(idProduto, IdEstoque,  Quantidade);
  Controller.Destroy;

end;

end.
