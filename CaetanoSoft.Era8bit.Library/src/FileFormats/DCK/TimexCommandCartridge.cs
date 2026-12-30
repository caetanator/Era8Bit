/**
 * TimexCommandCartridge.cs
 *
 * PURPOSE
 *  This is a library to read and write the contents of 8-bit related files (.TZX, .TAP, .DCK, .IMG, etc.).
 *  This class read and writes from the .DCK media file format that stores Timex Command Cartridges for the 
 *  Timex Sinclair/Computer 2068 (TS2068/TC2068) and Unipolbrit Komputer 2086 (UK2086).
 *
 * CONTACTS
 *  Bug reports and feature requests for the "Era 8-bit -- Library" project:
 *      https://github.com/caetanator/Era8Bit
 *
 * COPYRIGHT
 *  Copyright (C) 2016-2026  José Caetano Silva
 *  
 *  This program is free software: you can redistribute it and/or modify
 *  it under the terms of the GNU General Public License as published by
 *  the Free Software Foundation, either version 3 of the License, or
 *  (at your option) any later version.
 *  
 *  This program is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU General Public License for more details.
 *  
 *  You should have received a copy of the GNU General Public License
 *  along with this program.  If not, see <http://www.gnu.org/licenses/>.
 *
 * HISTORY
 *  2016-12-01: Created.
 */

using System;
using System.IO;
using System.Collections.Generic;

using CaetanoSoft.Era8bit.MediaFormats;

namespace CaetanoSoft.Era8bit.FileFormats.DCK
{
    /// <summary>
    /// DCK file format reader and writer.
    /// <para>This file format is used to store images of Timex Command Cartridges (TCC), used by TS2068 and TC2068 computers.</para>
    /// <para>TCC actually add up to 64K of additional ROM and/or RAM memory to the computer.</para>
    /// <para>Timex made the TS1510 cartridge player to add the command cartridges to the TS1000 and TS1500 computer. These cartridges 
    /// are incompatible with the TS2068 cartridges.</para>
    /// <para>ZX Interface 2 (IF2) cartridges are also incompatible.</para>
    /// </summary>
    public class TimexCommandCartridge : IMediaFormat
    {
        #region Interface IMediaFormat
        public override MediaFormatTypeEnum MediaFormatType { get; protected set; } = MediaFormatTypeEnum.Cartridge;

        public override MediaDataTypeEnum MediaDataType { get; protected set; } = MediaDataTypeEnum.Memory;

        public override String[] Extensions { get; protected set;  } = { "dck" };

        public override string Description
        {
            get
            {
                return "Timex Command Cartridge (TCC)";
            }

            protected set { }
        }

        public override String FileName { get; protected set; } = "";

        public override long FileSize { get; protected set; } = 0;

        public override bool DataChanged { get; protected set; } = false;

        public override void Read(Stream cartridgeFile)
        {
            while ((this.FileSize - cartridgeFile.Position) >= 9)
            {
                try
                {
                    TimexCommandCartridgeBanks TCCBank = new TimexCommandCartridgeBanks();
                    TCCBank.Read(cartridgeFile);
                    this.TCCBanks.Add(TCCBank);
                }
                catch
                {
                    throw;
                }
            }
        }

        public override void Write(Stream streamOut)
        {
            throw new NotImplementedException();
        }

        public override void Load(String fileName)
        {
            // Validate parameters
            if (string.IsNullOrWhiteSpace(fileName))
            {
                throw new ArgumentNullException(nameof(fileName));
            }

            // Parameters OK
            this.FileName = fileName;
            using (var cartridgeFile = new FileStream(fileName, FileMode.Open, FileAccess.Read))
            {
                try
                {
                    this.FileSize = cartridgeFile.Length;
                    this.Read(cartridgeFile);
                    long fileSize = this.FileSize - cartridgeFile.Position;
                    if (fileSize != 0)
                    {
                        throw new Exception("Bad file size");
                    }
                }
                catch
                {
                    throw;
                }
            }
        }

        public override void Save(String fileName, uint fileVersion = 0)
        {
            // Validate parameters
            if (string.IsNullOrWhiteSpace(fileName))
            {
                throw new ArgumentNullException(nameof(fileName));
            }

            using (var cartridgeFile = new FileStream(fileName, FileMode.OpenOrCreate, FileAccess.Write))
            {
                try
                {
                    this.Write(cartridgeFile);
                    long fileSize = cartridgeFile.Length;
                    if (fileSize >= 9)
                    {
                        this.FileName = fileName;
                        this.FileSize = fileSize;
                        this.DataChanged = false;
                    }
                    else
                    {
                        throw new Exception("Bad file size");
                    }
                }
                catch
                {
                    throw;
                }
            }
        }

        public override List<String[]> GetInfo()
        {
            List<String[]> retList = new List<string[]>();
            retList.Add(new String[2] { "File Name", Path.GetFileName(this.FileName) });
            retList.Add(new String[2] { "File Size", this.FileSize.ToString() + " Bytes" });
            retList.Add(new String[2] { "File Type Description", this.Description });
            foreach (TimexCommandCartridgeBanks TCCBank in this.TCCBanks)
            {
                try
                {
                    retList.AddRange(TCCBank.GetInfo());
                }
                catch
                {
                    throw;
                }
            }

            return retList;
        }

        public override object GetData()
        {
            // TODO: Not implemented
            throw new NotImplementedException();
        }

        public override void SetData(object objData)
        {
            // TODO: Not implemented
            throw new NotImplementedException();
        }
        #endregion // Interface IMediaFormat

        #region Class Properties
        List<TimexCommandCartridgeBanks> TCCBanks;
        #endregion // Class Properties

        #region Class Constructors
        public TimexCommandCartridge()
        {
            TCCBanks = new List<TimexCommandCartridgeBanks>();
        }

        public TimexCommandCartridge(String fileName)
        {
            TCCBanks = new List<TimexCommandCartridgeBanks>();
            this.Load(fileName);
        }
        #endregion // Class Constructors

        #region Class Methods

        #endregion // Class Methods
    }
}

