using Microsoft.AspNetCore.Mvc;
using System.Threading.Tasks;
using WebApplication4.Contract;
using WebApplication4.model;
using WebApplication4.services;

namespace WebApplication4.Controllers
{
    [ApiController]
    [Route("[controller]")]
    public class TheatreController : Controller
    {
       private readonly ITheatreservice _theatreservice;
        public TheatreController(ITheatreservice theatreservice)
        {
            _theatreservice = theatreservice;
        }
        [HttpPost("Add")]
        public async Task<IActionResult> AddtheatreAsync(int Movieid, int Theatreid, string TDescrip, string TTitle)
        {
            var result = await _theatreservice.AddtheatreAsync(Movieid, Theatreid, TDescrip, TTitle);
            return Ok(result);
        }

        [HttpGet("Get_theatre_list")]

        public async Task<IActionResult> GetallTheatreAsync(int movieid)
        {
            var result = await _theatreservice.GetallTheatreAsync(movieid);
            return Ok(result);
        }

        [HttpGet("gettheatre")]

        public async Task<IActionResult> GetTheatreAsync(int theatreID)
        {
            var result = await _theatreservice.GetTheatreAsync(theatreID);
            return Ok(result);
        }
    }
}


