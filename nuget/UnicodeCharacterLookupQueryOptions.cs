using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.UnicodeCharacterLookup
{
    /// <summary>
    /// Query options for the Unicode Character Lookup API
    /// </summary>
    public class UnicodeCharacterLookupQueryOptions
    {
        /// <summary>
        /// The Unicode character to lookup. Whitespace characters such as a no-break space or a tab are looked up as sent. Supply either character or codepoint.
        /// </summary>
        [JsonProperty("character")]
        public string Character { get; set; }

        /// <summary>
        /// The Unicode codepoint in hex (e.g., '1F44B', 'U+1F44B' or '0x1F44B'); HTML entities (&#x1F44B; or &#128075;) and JS/JSON escapes (\u{1F44B}, \uD83D\uDC4B) are accepted too, as is a decimal code point too large to be hex (128075). Supply either character or codepoint.
        /// </summary>
        [JsonProperty("codepoint")]
        public string Codepoint { get; set; }
    }
}
