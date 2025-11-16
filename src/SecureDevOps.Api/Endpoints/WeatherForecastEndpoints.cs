using SecureDevOps.Api.Domain;

namespace SecureDevOps.Api.Endpoints;

public static class WeatherForecastEndpoints
{
    private static readonly string[] Summaries =
    [
        "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
    ];

    private static Task<WeatherForecast[]> GetForecasts()
    {
        var forecast = Enumerable.Range(1, 5).Select(index =>
                new WeatherForecast
                (
                    DateOnly.FromDateTime(DateTime.Now.AddDays(index)),
                    Random.Shared.Next(-20, 55),
                    Summaries[Random.Shared.Next(Summaries.Length)]
                ))
            .ToArray();
        return Task.FromResult(forecast);
    }

    public static void MapWeatherForecastEndpoints(this IEndpointRouteBuilder app)
    {
        var group = app.MapGroup("/api/v1/weatherforecast")
            .WithTags("WeatherForecast");

        group.MapGet("", async () => await GetForecasts())
            .WithSummary("Get Weather Forecasts")
            .WithDescription("Returns a list of weather forecasts")
            .Produces<WeatherForecast[]>();
    }
}