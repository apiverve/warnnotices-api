# WARN Notices API

WARN Notices is a WARN Act notices API that searches the layoff and closure notices employers file with state labor departments, covering California, New Jersey, Ohio, Texas and Virginia. Search by company name, state and date range to get each notice's company, state, city, notice date, effective date and whether it is a closure or a layoff, while paid plans add the number of employees affected and the site's street address, county and ZIP code.

[![npm version](https://img.shields.io/npm/v/@apiverve/warnnotices.svg)](https://www.npmjs.com/package/@apiverve/warnnotices)

This is a JavaScript wrapper for the [WARN Notices API](https://apiverve.com/marketplace/warnnotices?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/warnnotices
```

Using yarn:
```shell
yarn add @apiverve/warnnotices
```

---

## Configuration

Before using the WARN Notices API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The WARN Notices API documentation is found here: [https://docs.apiverve.com/ref/warnnotices](https://docs.apiverve.com/ref/warnnotices?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const warnnoticesAPI = require('@apiverve/warnnotices');
const api = new warnnoticesAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  company: "Genentech",
  state: "TX",
  type: "closure",
  from: "2026-01-01",
  to: "2026-12-31",
  limit: 25
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  company: "Genentech",
  state: "TX",
  type: "closure",
  from: "2026-01-01",
  to: "2026-12-31",
  limit: 25
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  company: "Genentech",
  state: "TX",
  type: "closure",
  from: "2026-01-01",
  to: "2026-12-31",
  limit: 25
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "count": 1,
    "totalMatches": 1,
    "from": "2026-01-01",
    "to": "2026-12-31",
    "statesSearched": [
      "CA",
      "NJ",
      "OH",
      "TX",
      "VA"
    ],
    "notices": [
      {
        "company": "Genentech, Inc.",
        "state": "CA",
        "city": "South San Francisco",
        "noticeDate": "2026-06-26",
        "noticeDatePrecision": "day",
        "effectiveDate": "2026-07-29",
        "type": "layoff",
        "typeDetail": "Layoff Permanent",
        "employeesAffected": 103,
        "address": "1 DNA Way",
        "county": "San Mateo",
        "zip": "94080"
      }
    ]
  }
}
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
