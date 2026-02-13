using Microsoft.AspNetCore.Mvc;
using WebApplication4.Contract;
using WebApplication4.services;

namespace WebApplication4.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        private readonly IAuthservice _authservice;
        public AuthController (IAuthservice authservice)
        {
            _authservice = authservice;
        }
        [HttpPost("register")]

        public async Task<IActionResult> Register(string username, string emailID, string password)
        {
            var result = await _authservice.RegisterUserAsync(username, emailID, password);

            return Ok(result);
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login(string emailID, string password)
        {
            var result = await _authservice.LoginUserAsync(emailID, password);
            return Ok(result);
        }



    }
}
