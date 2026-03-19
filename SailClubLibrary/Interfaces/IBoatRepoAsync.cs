using SailClubLibrary.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace SailClubLibrary.Interfaces
{
    /// <summary>
    /// Interface for the BoatRepository Class
    /// </summary>
    public interface IBoatRepoAsync
    {
        #region Properties
        public int Count { get; }
        #endregion

        #region Methods
        Task <List<Boat>> GetAllBoats();
        Task AddBoat(Boat boat);
        Task RemoveBoat(string sailNumber);
        Task UpdateBoat(Boat boat);
        Task <Boat?> SearchBoat(string sailNumber);
        List<Boat> FilterBoats(string filterCriteria);
        #endregion
    }
}