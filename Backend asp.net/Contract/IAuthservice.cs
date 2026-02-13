using Microsoft.AspNetCore.Mvc;
using WebApplication4.dto;

namespace WebApplication4.Contract
{
    public interface IAuthservice
    {
        Task<string> RegisterUserAsync(string username, string password, string emailID);

        Task<loginresponse> LoginUserAsync(string emailID, string password);
    }

}
