using Dapper;
using System.Data;
using System.Data.Common;
using WebApplication4.Contract;
using WebApplication4.model;

namespace WebApplication4.services
{
    public class movieservice : Imovieservice
    {
        private readonly IDbConnection _dbconnection;
        private object _dbConnection;

        public movieservice(IDbConnection dbconnection)
        {
            _dbconnection = dbconnection;
        }

        public async Task<string> AddMovieAsync(string Title, string Descrip, DateTime Showdate, int UserID, string location, int movieid)
        {
            var result= await _dbconnection.ExecuteAsync(
                "INSERT INTO movielist (title,descrip,showdate,userID,location, movieid) VALUES (@title, @descrip, @showdate,@userID ,@location, @movieid)",
               new { title = Title, descrip = Descrip,showdate= Showdate, userID = UserID ,location=location, movieid=movieid});


            if (result > 0)
            {

                return "Movie Added succesfully";
            }
            else
            {
                return "failed";
            }
        }
        public async Task<moviemodel> GetMovieAsync(int movieID)

        {
            var result = await _dbconnection.QueryFirstOrDefaultAsync<moviemodel>(
                "SELECT * FROM movielist where movieid=@movieid",
                new { movieID = movieID });

            return result;


        }
        public async Task<IEnumerable<moviemodel>> GetallMovieAsync(int userID)
        {
            var result = await _dbconnection.QueryAsync<moviemodel>(
                "SELECT * FROM movielist where userID=@userID",
                new
                {
                    userID = userID
                });

            return result;

        }


    }
}
