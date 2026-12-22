Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906885;
	b=Xo8kYQI3l3vg3z6emJ82HdI+IxWtkZ5AwZfxu6gUZKid83HTvMWCw4MHOzF/2fllQ2yZ
	 d5dbn1NMFNxQrRLJhpHiQLlXqVmp2nkutXxfrap8YGwujIJPaeSnZ+/IRB4U7OIMFQT4q
	 7E4DNwG0fmoATxZTK2iigdPjIsaiILtajMPl+Ef4arTlgxJIe2LQuRV9bW2SwCn+YPMAv
	 oev/+RL6bgj5anKN07QBa0wX2tzI9qW0Mp2JKcomOP74ey/qBV0xuHKwegMX1qRIM0B9J
	 huMBEnGgvLZxKJgFVL8ucN0u7PYoQJAg+dOcnq34t+gaYxfSgFmE1Vrsh3cOHPZolyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xdKBUJDeEUCvQxAk2VjdvRP0uQg6dC+PcjRC4wQWCU=;
	b=W4zo8PdRAAwUvYZ546xDkMjJOBPl/Ilok+wG4WAxY+QCodaY0m+d3Fcv0tJULuMLNEOi
	 6mk9jHAhiIki65naiPk/wVm0Bw6UQl+Q0lsrNg+CrvZhSQMNFqBMaBCHBN8sL7N7V2RZD
	 22qB5CpCFLHyEPGm9lFvclxe0zYfHTqfNTEIekSGTR4UHq52VGZKjPZ4rtcmDTdTv2bXr
	 YawbC4TeIummphSy1yBHu1u5WlgWF1U0Y7ALJpyKx2aBbCllK1U1UwkYfaNlAwsDzm4gp
	 9ohwXOIOt/50Mx+m9BBb+mQbrUcAvt7svvE0i89Vo1C5g6t60sH3e7Cb2Th0TZl5ttQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBj6dZz0;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A514606A333
	for <linux-kbuild@vger.kernel.org>; Tue, 22 Dec 2026 02:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A514606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBj6dZz0
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-86653f6990fso136131a34.0
        for <linux-kbuild@vger.kernel.org>; Mon, 21 Dec 2026 18:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906884; x=1798511684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0xdKBUJDeEUCvQxAk2VjdvRP0uQg6dC+PcjRC4wQWCU=;
        b=oBj6dZz0MuZcMX6QLq1sQyHjmCyp2uryrjTsIRj10q364SiVlqTAtmQBefxUAVRl7S
         oTpl3CaoV0ZXEafbWoN4YzBArKccwcvbyubw8tBzWUmz75XwmcfQ2xlVcP9iGoU6anFZ
         ws//wLnUYP7+cI0z+zU/EN5U57v3aBCdZyWu6gZTLkP6Pv4ot4/6EwLk3zTvih4fdS8j
         5hbDn14iGafTvaPIrIPxjpsYqcayjDYOL7ua1KO2AHa8TNWJ8kkuqJ8cPaBRAXk/ZF4U
         EX527dpJx/iuvmgUiSLD7IVS8g7y8VQruzDwKR0CBAwQ3d28brm0VnMSXt6pWVRa00SC
         xh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906884; x=1798511684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xdKBUJDeEUCvQxAk2VjdvRP0uQg6dC+PcjRC4wQWCU=;
        b=iHqHAzavjqu/jDSJbFydoZn1p+pecdNV+RsG/twERYxDAE3pj+SZ+7w8C0StgIrqKS
         IDRTAbXdfP6ofYs+JAl0WsqJCGjDzHJwt9i+GtJb+oMcoXzpIJYjP8nkHsbvLLUN4yee
         iZQD/NeWfS0HcqvDQJ6hyCZNulfwDHWMUGO73/RI5BEca4hktB5HxgJ8ia9lv9HA3aNe
         Rh4H3iZ9/guBmcJQrwk4h/QVBgsa/+unSr1OeFRZ0mGM9xaMHpeFcQmskQM3cuGNsouz
         FTozn6lNTfCG4ktz8Fe+RmyKlfdhm5NSzm3SYdMaJa9vOdoRxt48AkDmRQ25www0zUfk
         kDgw==
X-Forwarded-Encrypted: i=1; AL+hErHZbI1CnZ5EWd4MsDmsHzK+piY/Z8rOYH9m2nIhAekmtPIbRGVcgXZP5GRQq9mKWHjH4B3TmGF4N5E5vZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEENClxQteZP3r0e9yIBZekLuDUduoT/hJS702tZelyxi0pJWwX
	FTQHLIx9ITz0df8D6aIA9uZMtOoaJKHTbflkbEzDInoGAujlblKjRTVZYAJYBUshIjp5MA==
X-Gm-Gg: AZFdTZfNK/fXmy8bssifAS3GbJTH3SDeIfqxMNma9IT7+nwZ3FYDs10QE0qdBiq/5n2
	CbXpkolG8SkOKu/erGoVEWZ/SgmkHLWBTPDEU5S8fZ/l9l/M7/rm0DECIttS4ZjyQ70rMROUn4h
	CUZ+e6f6pkwa8gGSE6rbJsEhqVQQAugeeCcP8bCwTYRGzLdYMKS0fTFdQ1wUFH4gq5Hxe4mVFyY
	uXM3+dJ4bHOpGUx0hH9R5tGqPIKraoo9o5D1qaRSiYJET9/7j9zt9ONN7TOK+cBwKJeTwEPv1Vu
	hg7shF+troKU88sLL30kwsiaVBZcFzCnZAXP5aYexJJwIp1jBHihOacqvbW0TLUe7RuaWjGMXmb
	m04c6Ur9YU4kN81OIy7hb2Og65gyN2hesKbPtC7cN5A7oGNUpsAMWjvffvc5lRjv9STRNAw81q7
	tdSLzmj7JCVNQXwCHrp88uUUp0dGJFeCnU8fvAUqQFbw/JggprY3RUfJRCSXydRAknhw9uh78p6
	OCob6g+DR4W8SP/dobNBPuwvaqWwN7yzbhQg0Nx7OeBPVu3a57PzbCn4oRjlkBQf5zjkz4WLGE8
	hZPCFbsILbnzXJiEekc9OirUFA1OJ+3+rfODn7qRWJ5gOjRxVnUkEih+2z/+4d86tgH0zQ7zdju
	1Sgleh/mfC9XLPc8PKpMT90SzoYvuq1nvKmLzblYNwFZOaLPdqLQ3HlCVeA==
X-Received: by 2002:a05:6820:a65f:10b0:71a:e96b:d51a with SMTP id 006d021491bc7-73ac45c6239mr400676eaf.21.1797906884287;
        Mon, 21 Dec 2026 18:34:44 -0800 (PST)
Received: from seth-starch.home.local ([199.244.54.128])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6ba05220sm7288132eaf.14.2026.12.21.18.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:34:42 -0800 (PST)
From: Seth Langer <langerseth15@gmail.com>
To: nathan@kernel.org,
	nsc@kernel.org
Cc: masahiroy@kernel.org,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Seth Langer <langerseth15@gmail.com>
Subject: [PATCH] kbuild: quote variable expansions in scripts/build-version
Date: Mon, 21 Dec 2026 20:34:07 -0600
Message-ID: <20261222023407.41401-1-langerseth15@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kbuild@vger.kernel.org
List-Id: <linux-kbuild.vger.kernel.org>
List-Post: <mailto:linux-kbuild@vger.kernel.org>
List-Help: <mailto:linux-kbuild+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kbuild+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kbuild+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kbuild+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The script increments the build number stored in .version and
falls back to 1 when the existing value cannot be incremented.

If .version contains the literal string '40 + 1', the unquoted
expansion of prev_ver causes expr to interpret it as an arithmetic
expression, producing 42 instead of falling back to 1.

Quote the variable expansions to prevent unintended word splitting
and pathname expansion.

Testing confirmed that valid build numbers are incremented as
expected and malformed inputs trigger the existing fallback.

The script was identified using shellcheck-batch (scbatch).
ShellCheck reported the unquoted expansions (SC2086).
Codex assisted with automated regression testing, and ChatGPT
assisted with the commit message.

Signed-off-by: Seth Langer <langerseth15@gmail.com>
---
 scripts/build-version | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/scripts/build-version b/scripts/build-version
index 537d45815083..69bb7104fa80 100755
--- a/scripts/build-version
+++ b/scripts/build-version
@@ -2,9 +2,9 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 prev_ver=$(cat .version 2>/dev/null) &&
-ver=$(expr ${prev_ver} + 1 2>/dev/null) ||
+ver=$(expr "${prev_ver}" + 1 2>/dev/null) ||
 ver=1
 
-echo ${ver} > .version
+echo "${ver}" > .version
 
-echo ${ver}
+echo "${ver}"
-- 
2.56.1

