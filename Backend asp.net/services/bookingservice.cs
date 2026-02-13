using Dapper;
using System.Data;
using WebApplication4.Contract;
using WebApplication4.model;

namespace WebApplication4.services
{
    public class bookingservice : IBook
    {
        private readonly IDbConnection _dbconnection;

        public bookingservice (IDbConnection dbconnection)
        {
            _dbconnection = dbconnection;
        }

        public async Task<string> AddBookAsync(string Title, string TDescrip, int UserID, int movieid)
        {
            var result = await _dbconnection.ExecuteAsync(
                "INSERT INTO booking (title,Tdescrip,userID, movieid) VALUES (@title, @TDescrip, @userID, @movieid)",
               new { title = Title, Tdescrip = TDescrip,  userID = UserID,  movieid = movieid });


            if (result > 0)
            {

                return "Booked succesfully";
            }
            else
            {
                return "Booking failed";
            }
        }
        public async Task<IEnumerable<bookmodel>> GetallBookAsync(int userid)
        {
            var result= await _dbconnection.QueryAsync<bookmodel>(
                "select*from booking where userid=@userid",
                new { userid = userid });
            return result;
        }
    }
}
