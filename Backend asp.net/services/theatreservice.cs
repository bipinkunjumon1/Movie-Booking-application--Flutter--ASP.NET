using Dapper;
using System.Data;
using System.Data.Common;
using WebApplication4.Contract;
using WebApplication4.model;

namespace WebApplication4.services
{
    public class theatreservice: ITheatreservice
    {

        private readonly IDbConnection _dbConnection;
        public theatreservice(IDbConnection dbConnection)
        {
            _dbConnection = dbConnection;
        }
        public async Task<string> AddtheatreAsync(int Movieid, int Theatreid ,string TDescrip, string TTitle)
        {
            var result = await _dbConnection.ExecuteAsync(
                "INSERT INTO theatre (movieid, theatreid, Tdescrip, Ttitle) values (@movieid, @theatreid, @Tdescrip, @Ttitle)",
                new { movieid = Movieid, theatreid = Theatreid, Tdescrip = TDescrip, Ttitle = TTitle });

            if(result>0)
            {
                return "THeatre Added sucessfully";
            }
            else
            {
                return "Theatre adding failed";
            }
        }

        public async Task<theatremodel> GetTheatreAsync(int theatreID)

        {
            var result = await _dbConnection.QueryFirstOrDefaultAsync<theatremodel>(
                "SELECT * FROM theatre where theatreid=@theatreid",
                new { theatreID = theatreID });

            return result;


        }

        public async Task<IEnumerable<theatremodel>> GetallTheatreAsync(int movieid)
        {
            var result = await _dbConnection.QueryAsync<theatremodel>(
                "SELECT * FROM theatre WHERE movieid = @movieid",
                new { movieid });

            return result;
        }


    }
}
