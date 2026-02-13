using WebApplication4.model;

namespace WebApplication4.Contract
{
    public interface ITheatreservice
    {
        Task<string> AddtheatreAsync(int Movieid, int Theatreid, string TDescrip, string TTitle);

        Task<IEnumerable<theatremodel>>GetallTheatreAsync(int movieid);

        Task<theatremodel> GetTheatreAsync(int theatreID);
    }
}
