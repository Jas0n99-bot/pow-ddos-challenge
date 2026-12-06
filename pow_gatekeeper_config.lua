-- NOTE: This file gets placed in /etc/nginx/snippets

-- Common Configuration
--
-- Difficulty is NOT set here. It is passed to pow.check(difficulty) from the
-- Nginx access_by_lua_block (see README.md for examples).
--
-- Difficulty is measured in leading zero BITS of the SHA256 hash (1-28).
-- Each +1 bit = 2x harder. Default when omitted is 12 bits (~4,096 hashes).
--
--   Bits | Expected Hashes | Approx Time (135k hashes/s)
--   -----|-----------------|----------------------------
--    8   | 256             | ~1ms
--   12   | 4,096           | ~15ms   (approx. old difficulty 3)
--   16   | 65,536          | ~240ms  (old difficulty 4)
--   20   | 1,048,576       | ~3.8s   (old difficulty 5)
--   24   | 16,777,216      | ~61s    (old difficulty 6)
--   28   | 268,435,456     | ~16min  (old difficulty 7 - honeypot)
--
-- See the header comment in pow_gatekeeper.lua for the full 1-28 table.
return {
    secret = "CHANGE-ME-USE-LONG-RANDOM-STRING-HERE",  -- HMAC secret key, easily generate random secret with: openssl rand -base64 48 | tr -d '+/='
    expire_time = 86400,             -- Session (Cookie) duration in seconds (default: 86400 = 1 day)
    rate_limit = 10,                 -- Max challenge requests per IP, per minute. NOTE: Each valid challenge will be minimum of 2 requests (ISSUED, VERIFIED)
    proxy_mode = "direct",           -- IP detection: "direct", "cloudflare", or "proxy" (default: direct)
}
