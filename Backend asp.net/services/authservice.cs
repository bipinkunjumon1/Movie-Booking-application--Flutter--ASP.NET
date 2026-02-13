using Dapper;
using Microsoft.AspNetCore.Mvc;
using System.Data;
using WebApplication4.Contract;
using WebApplication4.dto;
using WebApplication4.model;

namespace WebApplication4.services
{
    public class authservice : IAuthservice
    {
        private readonly IDbConnection _dbConnection;
        private readonly IConfiguration _configuration;

        public authservice(IDbConnection dbConnection, IConfiguration configuration)
        {
            _dbConnection = dbConnection;
            _configuration = configuration;
        }

        public async Task<string> RegisterUserAsync(string username, string password, string emailID)
        {
            var existinguser = await _dbConnection.QueryFirstOrDefaultAsync<Userss>(
                "SELECT * FROM users WHERE emailID = @emailID", new { emailID });

            if (existinguser != null)
            {
                return "User already exists";
            }

            var hashedpassword = BCrypt.Net.BCrypt.HashPassword(password);

            var result = await _dbConnection.ExecuteAsync(
                "INSERT INTO users (username, emailID, password) VALUES (@username, @emailID, @password)",
                new { username = username, password = hashedpassword, emailID = emailID });

            return result > 0 ? "Registration Successful!" : "Failed";
        }



        public async Task<loginresponse> LoginUserAsync(string emailID, string password)
        {




            var existingUser = await _dbConnection.QueryFirstOrDefaultAsync<Userss>(
                "SELECT * FROM Users WHERE emailID = @emailID ", new { emailID = emailID });
            if (existingUser == null)
            {
                return new loginresponse
                {
                    message = "incorrect credentials"
                };
            }
            var hashedpassword = BCrypt.Net.BCrypt.Verify(password, existingUser.password);
        
            if (hashedpassword == true)
            {

                return new loginresponse
                {
                    userID = existingUser.userid,
                    username = existingUser.username,
                    message = "login sucessful",
              



                };
            }
            else
            {
                return new loginresponse
                {

                    message = "incorrect credentials"
                };
            }
        }


    }
}
