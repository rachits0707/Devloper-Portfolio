"""Fetch sample posts from JSONPlaceholder and save them as JSON."""

import json
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

API_URL = "https://jsonplaceholder.typicode.com/posts"
OUTPUT_FILE = Path(__file__).with_name("api_response.json")


def fetch_posts():
    request = Request(
        API_URL,
        headers={"User-Agent": "BeginnerDeveloperPortfolio/1.0"},
    )
    with urlopen(request, timeout=15) as response:
        if response.status != 200:
            raise RuntimeError(f"API returned HTTP status {response.status}")
        return json.loads(response.read().decode("utf-8"))


def main():
    try:
        posts = fetch_posts()
        OUTPUT_FILE.write_text(
            json.dumps(posts, indent=2, ensure_ascii=False),
            encoding="utf-8",
        )
        print(f"Success: received {len(posts)} records.")
        print(f"Saved JSON response to: {OUTPUT_FILE}")
        if posts:
            print("\nFirst record:")
            print(json.dumps(posts[0], indent=2))
    except (HTTPError, URLError, TimeoutError, RuntimeError, json.JSONDecodeError) as error:
        print(f"Could not fetch API data: {error}")
        print("Check your internet connection and try again.")


if __name__ == "__main__":
    main()
