using WebApplication4.model;

namespace WebApplication4.Contract
{
    public interface IBook
    {
        Task<string> AddBookAsync(string Title, string TDescrip, int UserID,  int movieid);
        Task<IEnumerable<bookmodel>> GetallBookAsync(int userid);
    }
}
