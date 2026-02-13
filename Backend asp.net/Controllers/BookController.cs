using Microsoft.AspNetCore.Mvc;
using WebApplication4.Contract;
using WebApplication4.model;

namespace WebApplication4.Controllers
{
    public class BookController : Controller
    {
        private readonly IBook _bookservice;
        public BookController(IBook bookservice)
        {
            _bookservice = bookservice;
        }
        [HttpPost("Book")]

        public async Task<IActionResult> Add(string Title, string TDescrip, int UserID,  int movieid)
        {
            var result = await _bookservice.AddBookAsync(Title, TDescrip, UserID, movieid );

            return Ok(result);
        }
        [HttpGet("Get_Booking")]

        public async Task<IActionResult> GetallBookAsync(int userid)
        {
            var result= await _bookservice.GetallBookAsync(userid);

            return Ok(result);
        }
    }
}
