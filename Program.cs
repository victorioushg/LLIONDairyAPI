using System.Text;
using BaseLib.Data;
using LLIONDairyAPI.Options;
using LLIONDairyAPI.Repositories.Farm;
using LLIONDairyAPI.Repositories.Health;
using LLIONDairyAPI.Repositories.Herd;
using LLIONDairyAPI.Repositories.Integration;
using LLIONDairyAPI.Repositories.Movements;
using LLIONDairyAPI.Repositories.Production;
using LLIONDairyAPI.Repositories.Reproduction;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi;

var builder = WebApplication.CreateBuilder(args);

var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")
    ?? throw new InvalidOperationException("ConnectionStrings:DefaultConnection is required.");
var jwtKey = builder.Configuration["Jwt:Key"]
    ?? throw new InvalidOperationException("Jwt:Key is required.");
var jwtIssuer = builder.Configuration["Jwt:Issuer"] ?? "http://localhost:5000";
var jwtAudience = builder.Configuration["Jwt:Audience"] ?? jwtIssuer;

builder.Services.Configure<LlionPlusOptions>(
    builder.Configuration.GetSection(LlionPlusOptions.SectionName));

builder.Services.AddSingleton(_ => new MySQLDataAccessor(connectionString));

builder.Services.AddSingleton<SectorRepository>();
builder.Services.AddSingleton<PastureRepository>();
builder.Services.AddSingleton<LotRepository>();
builder.Services.AddSingleton<BreedRepository>();
builder.Services.AddSingleton<AnimalRepository>();
builder.Services.AddSingleton<ReproductionRepository>();
builder.Services.AddSingleton<HealthRepository>();
builder.Services.AddSingleton<ProductionRepository>();
builder.Services.AddSingleton<MovementRepository>();
builder.Services.AddSingleton<LlionPlusIntegrationRepository>();

builder.Services.AddAuthentication(opt =>
{
    opt.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
    opt.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
})
.AddJwtBearer(options =>
{
    // Same issuer/audience pattern as llionAPI so tokens can be shared later.
    options.TokenValidationParameters = new TokenValidationParameters
    {
        ValidateIssuer = true,
        ValidateAudience = true,
        ValidateLifetime = true,
        ValidateIssuerSigningKey = true,
        ValidIssuer = jwtIssuer,
        ValidAudience = jwtAudience,
        IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey))
    };
});

builder.Services.AddAuthorization();

builder.Services.AddCors(options =>
{
    options.AddPolicy("EnableCORS", policy =>
    {
        policy.AllowAnyOrigin()
            .AllowAnyHeader()
            .AllowAnyMethod();
    });
});

builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(c =>
{
    c.SwaggerDoc("v1", new OpenApiInfo
    {
        Title = "LLION Dairy API",
        Version = "v1",
        Description = "Dairy farm API (Hato, Reproducción, Sanidad, Producción, Movimientos). Standalone now; bridge-ready for llionPlus."
    });
    c.CustomSchemaIds(type => (type.FullName ?? type.Name).Replace("+", "."));
    c.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        Description = "JWT Bearer token (compatible with llionAPI issuer/audience).",
        Name = "Authorization",
        In = ParameterLocation.Header,
        Type = SecuritySchemeType.Http,
        Scheme = "bearer",
        BearerFormat = "JWT"
    });
    c.AddSecurityRequirement(doc => new OpenApiSecurityRequirement
    {
        [new OpenApiSecuritySchemeReference("Bearer", doc)] = []
    });
});

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseDeveloperExceptionPage();
    app.UseSwagger();
    app.UseSwaggerUI(c => c.SwaggerEndpoint("/swagger/v1/swagger.json", "LLION Dairy API v1"));
}

app.UseHttpsRedirection();
app.UseCors("EnableCORS");
app.UseAuthentication();
app.UseAuthorization();
app.MapControllers();

app.Run();
