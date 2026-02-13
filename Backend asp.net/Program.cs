using Microsoft.Data.SqlClient;
using System.Data;
using WebApplication4.Contract;
using WebApplication4.services;

var builder = WebApplication.CreateBuilder(args);

// Register services
builder.Services.AddScoped<IAuthservice, authservice>();
builder.Services.AddScoped<Imovieservice, movieservice>();
builder.Services.AddScoped<ITheatreservice, theatreservice>();
builder.Services.AddScoped<IBook, bookingservice>();

builder.Services.AddScoped<IDbConnection>(sp =>
    new SqlConnection(builder.Configuration.GetConnectionString("DefaultConnection")));

// Add controllers and Swagger
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

// ? Add CORS
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowFlutterApp",
        builder => builder
            .AllowAnyOrigin()
            .AllowAnyMethod()
            .AllowAnyHeader());
});

var app = builder.Build();

// Configure middleware
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();

// ? Use CORS before Authorization
app.UseCors("AllowFlutterApp");

app.UseAuthorization();

app.UseStaticFiles();

app.MapControllers();

app.Run();
