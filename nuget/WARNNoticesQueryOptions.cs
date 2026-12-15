using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.WARNNotices
{
    /// <summary>
    /// Query options for the WARN Notices API
    /// </summary>
    public class WARNNoticesQueryOptions
    {
        /// <summary>
        /// Company name or part of it; every word must start a word of the name
        /// </summary>
        [JsonProperty("company")]
        public string Company { get; set; }

        /// <summary>
        /// Two-letter code of a covered state: CA, NJ, OH, TX or VA. Omit to search all
        /// </summary>
        [JsonProperty("state")]
        public string State { get; set; }

        /// <summary>
        /// Only notices of this type: closure, layoff or relocation
        /// </summary>
        [JsonProperty("type")]
        public string Type { get; set; }

        /// <summary>
        /// Earliest notice date, YYYY-MM-DD. Defaults to 365 days before to; the window can span at most 3 years
        /// </summary>
        [JsonProperty("from")]
        public string From { get; set; }

        /// <summary>
        /// Latest notice date, YYYY-MM-DD. Defaults to today, or a year after from
        /// </summary>
        [JsonProperty("to")]
        public string To { get; set; }

        /// <summary>
        /// Maximum notices to return (1-50); free plans get up to 5
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
