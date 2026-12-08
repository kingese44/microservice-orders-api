var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/healthz", () => Results.Ok(new { status = "healthy" }));
app.MapGet("/version", () => new { version = "v2" });
app.MapGet("/orders", () => new[]
{
    new { Id = 1, Item = "Widget", Quantity = 3 },
    new { Id = 2, Item = "Gadget", Quantity = 1 }
});

app.Run();
