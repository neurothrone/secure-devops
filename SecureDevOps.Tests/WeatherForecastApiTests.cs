using System.Net;
using System.Net.Http.Json;
using Microsoft.AspNetCore.Mvc.Testing;
using SecureDevOps.Api.Domain;

namespace SecureDevOps.Tests;

public class WeatherForecastApiTests(
    WebApplicationFactory<Program> factory
) : IClassFixture<WebApplicationFactory<Program>>
{
    private const string Endpoint = "/api/v1/weatherforecast";

    [Fact]
    public async Task GetWeatherForecast_ReturnsSuccess()
    {
        // Arrange
        var client = factory.CreateClient();

        // Act
        var response = await client.GetAsync(Endpoint);

        // Assert
        Assert.Equal(HttpStatusCode.OK, response.StatusCode);
    }

    [Fact]
    public async Task GetWeatherForecast_ReturnsJsonContent()
    {
        // Arrange
        var client = factory.CreateClient();

        // Act
        var response = await client.GetAsync(Endpoint);

        // Assert
        Assert.Equal("application/json", response.Content.Headers.ContentType?.MediaType);
    }

    [Fact]
    public async Task GetWeatherForecast_ReturnsFiveForecasts()
    {
        // Arrange
        var client = factory.CreateClient();

        // Act
        var forecasts = await client.GetFromJsonAsync<WeatherForecast[]>(Endpoint);

        // Assert
        Assert.NotNull(forecasts);
        Assert.Equal(5, forecasts.Length);
    }

    [Fact]
    public async Task GetWeatherForecast_ForecastsHaveValidData()
    {
        // Arrange
        var client = factory.CreateClient();

        // Act
        var forecasts = await client.GetFromJsonAsync<WeatherForecast[]>(Endpoint);

        // Assert
        Assert.NotNull(forecasts);
        Assert.All(forecasts, forecast =>
        {
            Assert.NotEqual(default, forecast.Date);
            Assert.InRange(forecast.TemperatureC, -20, 55);
            Assert.NotNull(forecast.Summary);
            Assert.NotEmpty(forecast.Summary);
        });
    }
}