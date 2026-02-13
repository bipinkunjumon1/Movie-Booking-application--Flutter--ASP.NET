using Microsoft.AspNetCore.Mvc;
using WebApplication4.Contract;
using WebApplication4.services;

namespace WebApplication4.Controllers
{
    public class movieController : Controller
    {

        private readonly Imovieservice _movieservice;
        public movieController(Imovieservice movieservice)
        {
            _movieservice = movieservice;
        }
        [HttpPost("Add")]

        public async Task<IActionResult> Add(string Title, string Descrip, DateTime Showdate, int UserID, string location, int movieid)
        {
            var result = await _movieservice.AddMovieAsync(Title, Descrip, Showdate, UserID, location, movieid);

            return Ok(result);
        }

        [HttpGet("get_list_of_movies")]

        public async Task<IActionResult> GetallMovieAsync(int userID)
        {
            var result = await _movieservice.GetallMovieAsync(userID);
            return Ok(result);
        }
       [HttpGet("getmovie")]

       public async Task<IActionResult> GetMovieAsync(int movieID)
        {
            var result= await _movieservice.GetMovieAsync(movieID);
            return Ok(result);
        }
    }
}
