using WebApplication4.model;

namespace WebApplication4.Contract
{
    public interface Imovieservice
    {
        Task<string> AddMovieAsync(string Title, string Descrip, DateTime Showdate, int UserID, string location, int movieid);

        Task<IEnumerable<moviemodel>> GetallMovieAsync(int userID);
        Task<moviemodel> GetMovieAsync(int movieID);
    }
}
