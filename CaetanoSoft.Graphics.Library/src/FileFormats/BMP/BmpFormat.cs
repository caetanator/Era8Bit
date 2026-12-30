/**
 * BmpFormat.cs
 *
 * PURPOSE
 *  This class represents an image format, by its ID, file extensions and MIME types, for Windows and OS/2 BMP files.
 *
 * CONTACTS
 *  For any question or bug report, regarding any portion of the "CaetanoSoft.Library -- Graphics" project:
 *      https://github.com/caetanator/Era8Bit
 *
 * COPYRIGHT
 *  Copyright (C) 2016-2024  José Caetano Silva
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
 *  2019-09-16: Created.
 *  2024-12-10: Renamed and updated.
 */

using System.Collections.Generic;

namespace CaetanoSoft.Graphics.FileFormats.Common
{
  /// <summary>
  /// This class represents an image format, by its ID, file extensions and MIME types, for Windows and OS/2 BMP files.
  /// </summary>
  internal sealed class BmpFormat : IImageFormat
  {
        // ** Constants

        /// Internal static string array for FileExtensions property
        private static readonly IEnumerable<string> _FileExtensions = new[] { "bmp", "dib" };

        /// Internal static string array for MimeTypes property
        private static readonly IEnumerable<string> _MimeTypes = new[] { "image/bmp", "image/x-windows-bmp" };

        // ** Override properties of IImageFormat

        /// <inheritdoc/>
        public string ID => "BMP";

        /// <inheritdoc/>
        public IEnumerable<string> FileExtensions => _FileExtensions;

        /// <inheritdoc/>
        public IEnumerable<string> MimeTypes => _MimeTypes;
    }
}
