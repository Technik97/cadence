var builder = WebApplication.CreateBuilder(args);

builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.MapGet("/", () => Results.Ok(new { message = "TimeSeries Engine is running..." }));
app.MapGet("/health", () => Results.Ok(new { status = "ok" }));

app.Run();

public record IngestPoint(string Metric, DateTimeOffset Timestamp, double value);
public record BatchIngestRequest(List<IngestPoint> Points);
public record QueryResultPoints(DateTimeOffset Timestamp, double Value);

public enum Aggregation { None, Avg, Min, Max, Sum, Count }
public readonly record struct Point(DateTimeOffset Timestamp, double Value);